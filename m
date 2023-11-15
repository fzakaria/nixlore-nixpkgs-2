From: "Samuel-Martineau" <Samuel-Martineau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.builder: Example flake throws `both null and not null` error on `system.nixos.revision`
Date: Wed, 15 Nov 2023 02:14:26 +0000
Message-ID: <229542.c1811692699@nixpkgs.nixlore.dev>
In-Reply-To: <229542@nixpkgs.nixlore.dev>
References: <229542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229542#issuecomment-1811692699
X-GitHub-Login: Samuel-Martineau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still doesn't work for me: `error: a 'x86_64-linux' with features {} is required to build '/nix/store/pvbyf17zrrasf48wncdkgbfjd3pplbpv-append-initrd-secrets.drv', but I am a 'x86_64-darwin' with features {benchmark, big-parallel, nixos-test}`

I was also running into this issue until I realized my (very dumb) mistake: the imperative commands shown in the [manual](https://nixos.org/manual/nixpkgs/stable/#sec-darwin-builder) are not an alternative to the declarative configuration, but required to bootstrap them (@sikmir, perhaps this is also your issue?). Thanks @DavSanchez  and @Gabriella439 for your explanations!

In case it helps anyone, this is the module I use to load the virtual machine.
```nix
{
  inputs,
  system,
  pkgs,
  lib,
  ...
}: let
  linuxSystem = builtins.replaceStrings ["darwin"] ["linux"] system;

  darwin-builder = lib.nixosSystem {
    system = linuxSystem;
    modules = [
      "${inputs.nixpkgs}/nixos/modules/profiles/macos-builder.nix"
      {
        virtualisation.host.pkgs = pkgs;
        system.nixos.revision = lib.mkForce null;
      }
    ];
  };
in {
  nix.distributedBuilds = true;
  nix.buildMachines = [
    {
      hostName = "localhost";
      sshUser = "builder";
      publicHostKey = "c3NoLWVkMjU1MTkgQUFBQUMzTnphQzFsWkRJMU5URTVBQUFBSUpCV2N4Yi9CbGFxdDFhdU90RStGOFFVV3JVb3RpQzVxQkorVXVFV2RWQ2Igcm9vdEBuaXhvcwo=";
      system = linuxSystem;
      maxJobs = 4;
      supportedFeatures = ["kvm" "benchmark" "big-parallel"];
      protocol = "ssh-ng";
    }
  ];

  launchd.daemons.darwin-builder = {
    command = "${darwin-builder.config.system.build.macos-builder-installer}/bin/create-builder";
    serviceConfig = {
      KeepAlive = true;
      RunAtLoad = true;
      StandardOutPath = "/var/log/darwin-builder.log";
      StandardErrorPath = "/var/log/darwin-builder.log";
      WorkingDirectory = "/etc/nix/";
    };
  };
}
```

Hopefully someone can learn from my mistakes :)

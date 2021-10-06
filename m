From: "KyleOndy" <KyleOndy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nzbget: add settings option
Date: Wed, 06 Oct 2021 02:14:30 +0000
Message-ID: <132722.c935268228@nixpkgs.nixlore.dev>
In-Reply-To: <132722@nixpkgs.nixlore.dev>
References: <132722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132722#issuecomment-935268228
X-GitHub-Login: KyleOndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @KyleOndy can you please paste your configuration?

~I was working on providing a minimal example, and cannot reproduce it. Let me keep bifurcating my configuration.~

Here is a minimal example. 

```nix
# nzbget-demo.nix
{ config, ... }:

{
  nixpkgs.config.allowUnfree = true;
  users.users.root.password = "hunter2";

  services.nzbget = {
    enable = true;
    settings = {
      ControlUsername = "nzbget";
      ControlPassword = "hunter2";
      "Server1.Name" = "example";
      "Server1.Active" = "yes";
      "Server1.Host" = "example.com";
      "Server1.Username" = "foo";
      "Server1.Password" = "bat";
    };
  };
  networking.firewall.allowedTCPPorts = [ 6789 ];
}
```

Create the VM by running `nixos-rebuild build-vm -I nixos-config=./nzbget-demo.nix && QEMU_NET_OPTS="hostfwd=tcp::6789-:6789" ./result/bin/run-nixos-vm`

Opening http://localhost:6789 shows that changes in `ControlUsername` or `ControlPassword` take effect, but I can not get any values for `Server1` to appear in the web configuration.

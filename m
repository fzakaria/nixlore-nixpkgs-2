From: "MaxDaten" <MaxDaten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.builder: Example flake throws `both null and not null` error on `system.nixos.revision`
Date: Fri, 11 Aug 2023 14:28:40 +0000
Message-ID: <229542.c1674886874@nixpkgs.nixlore.dev>
In-Reply-To: <229542@nixpkgs.nixlore.dev>
References: <229542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229542#issuecomment-1674886874
X-GitHub-Login: MaxDaten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavSanchez Had the same problems this troubleshooting helped a lot, thx!

Additionally, my builder was not starting probably, investigating the logs `/var/log/darwin-builder.log` I discovered:

```txt
qemu-img: /nixos.qcow2: error while converting qcow2: Could not create '/nixos.qcow2': Read-only file system
mkdir: cannot create directory './keys': Read-only file system
Saving key "./keys/builder_ed25519" failed: No such file or directory
cmp: ./keys/builder_ed25519.pub: No such file or directory
```

changing the `serviceConfig` `WorkingDirectory` helped:

```nix
  launchd.daemons.darwin-builder = lib.mkIf enableDarwinBuilder {
    command = "${darwin-builder.config.system.build.macos-builder-installer}/bin/create-builder";
    serviceConfig = {
      KeepAlive = true;
      RunAtLoad = true;
      StandardOutPath = "/var/log/darwin-builder.log";
      StandardErrorPath = "/var/log/darwin-builder.log";
      WorkingDirectory = "/etc/nix/";
    };
  };
```

Now with PID:

```bash
sudo launchctl list | grep darwin-builder
59337   0       org.nixos.darwin-builder
```

My current working setup: https://github.com/MaxDaten/.home/blob/50afcbf9f1d567c9be821237bf70fd26fce9d252/machines/macos/modules/builder.nix#L50

Update:

Maybe better way to setup the working directory:
https://github.com/MaxDaten/.home/blob/08636ef675d5380839171ef54b7ad3fcfb40ca88/machines/macos/modules/builder.nix#L16C69-L16C69

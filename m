From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use `hostPlatform.system` in `nixos-generate-config`
Date: Sun, 11 Jun 2023 16:00:35 +0000
Message-ID: <228133.c1586226551@nixpkgs.nixlore.dev>
In-Reply-To: <228133@nixpkgs.nixlore.dev>
References: <228133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228133#issuecomment-1586226551
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I publish my own cross-compiled installer images [here](https://github.com/tpwrules/nixos-apple-silicon/tree/6b08b1821c45601c6833c9e5e391c0ab777631a5). They are designed to be cross-compiled from `x86_64-linux` to `aarch64-linux` (or built natively on `aarch64-linux`). When the cross-compiled image is booted on the `aarch64-linux` device and `nixos-generate-config` is run from that image on that device, it puts `nixpkgs.hostPlatform = "x86_64-linux";` into `hardware-configuration.nix` and the system does not build. It is absolutely not the case that `hardware-configuration.nix` is being moved between systems.

Using the linked commit on an `x86_64-linux` system:
```
$ nix eval .#installer-bootstrap.config.system.build.nixos-generate-config.stdenv.hostPlatform.system
"aarch64-linux"

$ nix eval .#installer-bootstrap.config.system.build.nixos-generate-config.system
"x86_64-linux"

$ nix build .#installer-bootstrap.config.system.build.nixos-generate-config

$ cat result/bin/nixos-generate-config | grep hostPlatform
push @attrs, "nixpkgs.hostPlatform = lib.mkDefault \"x86_64-linux\";";
```

You are right that `hostPlatform` is the right attribute and I did have a misconception about the terminology. But there is something wrong and the wrong `hostPlatform` is clearly being substituted even though the cross-compiled image builds and boots successfully and has for many months, including before this commit. It's not immediately clear to me what the issue is and if it's the fault of my configuration. Do you have any ideas?

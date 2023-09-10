From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix mdadm monitor service
Date: Sun, 10 Sep 2023 13:49:20 +0000
Message-ID: <123466.c1712819781@nixpkgs.nixlore.dev>
In-Reply-To: <123466@nixpkgs.nixlore.dev>
References: <123466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123466#issuecomment-1712819781
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't knowingly use `mdadm` on my system (default desktop). Eval started failing on `master` as:

```
$ nix build --no-link -f nixos system --keep-going
trace: warning: mdadm: Neither MAILADDR nor PROGRAM has been set. This will cause the `mdmon` service to crash.
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'nixos-system-nz-23.11pre-git'
         whose name attribute is located at /mnt/archive/big/git/nixpkgs-master/pkgs/stdenv/generic/make-derivation.nix:300:7

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-nz-23.11pre-git'

         at /mnt/archive/big/git/nixpkgs-master/nixos/modules/system/activation/top-level.nix:53:5:

           52|     passAsFile = [ "extraDependencies" ];
           53|     buildCommand = systemBuilder;
             |     ^
           54|

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The option `boot.initrd.extraFiles."/etc/mdadm.conf".enable' does not exist. Definition values:
       - In `/mnt/archive/big/git/nixpkgs-master/nixos/modules/tasks/swraid.nix': true
```

From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: References to `pkgs` from `~/.config/nixpkgs/config.nix` produce infinite recursion
Date: Wed, 02 Aug 2023 02:54:20 +0000
Message-ID: <246676.c1661412335@nixpkgs.nixlore.dev>
In-Reply-To: <246676@nixpkgs.nixlore.dev>
References: <246676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246676#issuecomment-1661412335
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also appears broken on Linux.

```shell
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 22.11 (Raccoon), 22.11.20230703.ea4c80b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
$  git rev-list a845397 -n 1
a845397040d1b85cec4ee41edb8598d8086c3d95
$ NIXPKGS_CONFIG=$(pwd)/../bug/config.nix nix-instantiate --eval --expr 'with import ./. {}; hello.version' --show-trace
error: infinite recursion encountered

       at /home/reckenrode/nixpkgs/../bug/config.nix:4:30:

            3| {
            4|   blocklistedLicenses = with pkgs.lib.licenses; [ agpl3Only agpl3Plus ];
             |                              ^
            5| }

       … while evaluating anonymous lambda

       at /home/reckenrode/nixpkgs/pkgs/stdenv/generic/check-meta.nix:41:40:

           40|   hasBlocklistedLicense = assert areLicenseListsValid; attrs:
           41|     hasLicense attrs && lib.lists.any (l: builtins.elem l blocklist) (lib.lists.toList attrs.meta.license);
             |                                        ^
           42|

       … from call site
# etc
```

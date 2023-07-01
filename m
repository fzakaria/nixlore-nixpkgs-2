From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs-tools: More PATH for mount.bcachefs
Date: Sat, 01 Jul 2023 15:34:04 +0000
Message-ID: <235950.rc1248874359@nixpkgs.nixlore.dev>
In-Reply-To: <235950.patch.ade5cfc04c21@nixpkgs.nixlore.dev>
References: <235950@nixpkgs.nixlore.dev> <235950.patch.ade5cfc04c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235950#discussion_r1248874359
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -63,7 +63,7 @@ stdenv.mkDerivation {
>    postFixup = ''
>      ln -s $out/bin/mount.bcachefs.sh $out/bin/mount.bcachefs
>      wrapProgram $out/bin/mount.bcachefs.sh \
> -      --prefix PATH : ${lib.makeBinPath [ getopt util-linux ]}
> +      --prefix PATH : $out/bin:${lib.makeBinPath [ getopt util-linux coreutils gawk ]}

I think this PR is no longer relevant with the latest bcachefs bump:

```
 File: ./result/bin/.mount.bcachefs-wrapped
──────────────────────────────────────────────────────────────────────────────────────────────
 #!/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin/sh
 
 SDIR="$(readlink -f "$0")"
 exec "${SDIR%/*}/bcachefs" mount "$@"
──────────────────────────────────────────────────────────────────────────────────────────────
```

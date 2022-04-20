From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cross-compilation fixes
Date: Wed, 20 Apr 2022 17:37:27 +0000
Message-ID: <169380.rc854392953@nixpkgs.nixlore.dev>
In-Reply-To: <169380.patch.c9d0bcbaaaed@nixpkgs.nixlore.dev>
References: <169380@nixpkgs.nixlore.dev> <169380.patch.c9d0bcbaaaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169380#discussion_r854392953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
> @@ -72,21 +67,15 @@ stdenv.mkDerivation rec {
>      # (multi-call binary). `apropos` is actually just a symlink to whatis. So we need to
>      # make sure that we don't wrap symlinks (since that changes argv[0] to the -wrapped name)
>      find "$out/bin" -type f | while read file; do
> -      wrapProgram "$file" --prefix PATH : "${groff}/bin"
> +      wrapProgram "$file" \
> +        --prefix PATH : "${lib.getBin groff}/bin" \
> +        --prefix PATH : "${lib.getBin zstd}/bin"

```suggestion
        --suffix PATH : "${lib.makebinPath [ groff zstd]}"
```

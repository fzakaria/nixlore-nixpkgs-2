From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-db: simplify wrapper
Date: Mon, 25 Apr 2022 23:29:16 +0000
Message-ID: <170344.rc858100786@nixpkgs.nixlore.dev>
In-Reply-To: <170344.patch.108cac596ef1@nixpkgs.nixlore.dev>
References: <170344@nixpkgs.nixlore.dev> <170344.patch.108cac596ef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170344#discussion_r858100786
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
> @@ -68,8 +68,7 @@ stdenv.mkDerivation rec {
>      # make sure that we don't wrap symlinks (since that changes argv[0] to the -wrapped name)
>      find "$out/bin" -type f | while read file; do
>        wrapProgram "$file" \
> -        --prefix PATH : "${lib.getBin groff}/bin" \
> -        --prefix PATH : "${lib.getBin zstd}/bin"
> +        --prefix PATH : "${lib.makeBinPath [ groff zstd ]}"

This will circumvent https://github.com/NixOS/nixpkgs/pull/128503. Not sure it that is a problem.

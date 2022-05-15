From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutar: make reproducible by default
Date: Sun, 15 May 2022 13:51:52 +0000
Message-ID: <107251.rc873173027@nixpkgs.nixlore.dev>
In-Reply-To: <107251.patch.1a574f9131c0@nixpkgs.nixlore.dev>
References: <107251@nixpkgs.nixlore.dev> <107251.patch.1a574f9131c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107251#discussion_r873173027
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/gnutar/default.nix b/pkgs/tools/archivers/gnutar/default.nix
> @@ -44,6 +44,12 @@ stdenv.mkDerivation rec {
>    doCheck = false; # fails
>    doInstallCheck = false; # fails
>  
> +  # set TAR_OPTIONS environment variable to make archives reproducible
> +  # https://github.com/NixOS/nixpkgs/issues/106643
> +  setupHook = writeText "setup-hook" ''
> +    export TAR_OPTIONS="''${SOURCE_DATE_EPOCH:+--mtime="@$SOURCE_DATE_EPOCH" --owner=0 --group=0 --numeric-owner} --sort=name ''${TAR_OPTIONS:-}"

the extra `''` look a bit weird to me, but I just verified in `nix-shell` that it does seem to have the desired effect, so OK ;)

From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindfs: enable darwin
Date: Sun, 07 Mar 2021 19:45:27 +0000
Message-ID: <115319.rc589077904@nixpkgs.nixlore.dev>
In-Reply-To: <115319.rc589070210@nixpkgs.nixlore.dev>
References: <115319@nixpkgs.nixlore.dev> <115319.rc589070210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115319#discussion_r589077904
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bindfs/default.nix b/pkgs/tools/filesystems/bindfs/default.nix
> @@ -20,6 +20,6 @@ stdenv.mkDerivation rec {
>      homepage    = "https://bindfs.org";
>      license     = lib.licenses.gpl2Only;
>      maintainers = with lib.maintainers; [ lovek323 lovesegfault ];
> -    platforms   = lib.platforms.unix;
> +    platforms   = lib.platforms.unix ++ lib.platforms.darwin;

Fixed, was confused by error that it's not supported on darwin when tried to install, but it was probably about fuse dependency.

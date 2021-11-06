From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bemenu: fix build against upcoming ncurses-6.3
Date: Sat, 06 Nov 2021 08:45:12 +0000
Message-ID: <144307.rc744101097@nixpkgs.nixlore.dev>
In-Reply-To: <144307.patch.e8815af10e64@nixpkgs.nixlore.dev>
References: <144307@nixpkgs.nixlore.dev> <144307.patch.e8815af10e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144307#discussion_r744101097
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bemenu/default.nix b/pkgs/applications/misc/bemenu/default.nix
> @@ -20,6 +20,16 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    # Pull fix pending upstream inclusion to fix build against ncurses-6.3:
> +    #  https://github.com/Cloudef/bemenu/pull/211
> +    (fetchpatch {
> +      name = "ncurses-6.3";
> +      url = "https://github.com/Cloudef/bemenu/commit/9e7ebd3bf68ccaa10f6856be0a905114d1c9962e.patch";

Looks like upstream did a rebase-and-merge, would you mind changing this to the mainline commit https://github.com/Cloudef/bemenu/commit/d31164db756989579468946aba62969e42c7ed28

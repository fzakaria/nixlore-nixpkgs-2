From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: add aarch64-darwin support
Date: Mon, 29 May 2023 08:23:58 +0000
Message-ID: <234732.rc1209058809@nixpkgs.nixlore.dev>
In-Reply-To: <234732.patch.ad2422ec8141@nixpkgs.nixlore.dev>
References: <234732@nixpkgs.nixlore.dev> <234732.patch.ad2422ec8141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234732#discussion_r1209058809
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/joplin-desktop/default.nix b/pkgs/applications/misc/joplin-desktop/default.nix
> @@ -8,17 +8,11 @@ let
> [...]
>  
>    src = fetchurl {
>      url = "https://github.com/laurent22/joplin/releases/download/v${version}/Joplin-${version}.${suffix}";
> -    sha256 = {
> -      x86_64-linux = "sha256-oo3li8w1uem9lyFqwnrZ7Fl1R7Hrd8W+PHcIiaL2/+U=";
> -      x86_64-darwin = "sha256-xYNp6WW8uPBrfuUgE5LI+1PuQK+vTA11eOtkz2ogpk0=";
> -    }.${system} or throwSystem;
> +    sha256 = if stdenv.isDarwin then "sha256-xYNp6WW8uPBrfuUgE5LI+1PuQK+vTA11eOtkz2ogpk0=" else "sha256-oo3li8w1uem9lyFqwnrZ7Fl1R7Hrd8W+PHcIiaL2/+U=";

Same here.

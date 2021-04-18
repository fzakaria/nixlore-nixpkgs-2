From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine, webkitgtk: try harder to avoid timeouts
Date: Sun, 18 Apr 2021 17:39:05 +0000
Message-ID: <119777.rc615430483@nixpkgs.nixlore.dev>
In-Reply-To: <119777.rc615364208@nixpkgs.nixlore.dev>
References: <119777@nixpkgs.nixlore.dev> <119777.rc615364208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119777#discussion_r615430483
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -177,11 +177,14 @@ stdenv.mkDerivation rec {
> [...]
> +
>    meta = {
>      description = "Web content rendering engine, GTK port";
>      homepage = "https://webkitgtk.org/";
>      license = licenses.bsd2;
>      platforms = platforms.linux ++ platforms.darwin;
>      maintainers = teams.gnome.members;
> +    timeout = 172800; # 48 hours (increased from the Hydra default of 10h)

I don't like the (repeated) failures for two reasons:
- no nice way of restarting all the corresponding propagated failures (without restarting others), and
- the interruptions seem to waste resources (assuming the build isn't really stuck but there are some other limits meant for that).

Still, I expect that the `big-parallel` tag would suffice on its own.

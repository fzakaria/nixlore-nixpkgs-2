From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pan: fix build and format
Date: Sun, 27 Jun 2021 16:02:39 +0000
Message-ID: <128313.rc659342540@nixpkgs.nixlore.dev>
In-Reply-To: <128313.rc659341089@nixpkgs.nixlore.dev>
References: <128313@nixpkgs.nixlore.dev> <128313.rc659341089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128313#discussion_r659342540
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/newsreaders/pan/default.nix b/pkgs/applications/networking/newsreaders/pan/default.nix
> @@ -1,24 +1,40 @@
> [...]
>    src = fetchurl {
>      url = "http://pan.rebelbase.com/download/releases/${version}/source/pan-${version}.tar.bz2";
>      sha256 = "17agd27sn4a7nahvkpg0w39kv74njgdrrygs74bbvpaj8rk2hb55";
>    };
> 
> +  patches = [
> +    # Take <glib.h>, <gmime.h>, "gtk-compat.h" out of extern "C"
> +    ./move-out-of-extern-c.diff

Work was in progress in [MR #14](https://gitlab.gnome.org/GNOME/pan/-/merge_requests/14), the diff was taken from them, with additional removals of `extern "C"` since it still wouldn't compile.

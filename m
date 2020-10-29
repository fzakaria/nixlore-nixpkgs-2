From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: make reproducible
Date: Thu, 29 Oct 2020 13:07:45 +0000
Message-ID: <102038.rc514243699@nixpkgs.nixlore.dev>
In-Reply-To: <102038.patch.dfe75b97ca68@nixpkgs.nixlore.dev>
References: <102038@nixpkgs.nixlore.dev> <102038.patch.dfe75b97ca68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102038#discussion_r514243699
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
> @@ -20,6 +20,14 @@ in stdenv.mkDerivation rec {
>      sha256 = "0k995rn96xkplrapz5k648j651wc43kq817xk1x8280h16gsfxa6";
>    };
>  
> +  patches = [
> +    # Fix documentation to be reproducible.
> +    (fetchpatch {
> +      url = "https://gitlab.freedesktop.org/wayland/wayland/-/commit/f54158c10f687ceedaf07a348af362b9b25b97b4.patch";

Could we use https://gitlab.freedesktop.org/wayland/wayland/-/commit/e53e0edf0f892670f3e8c5dd527b3bb22335d32d.patch from the merged commit in the master branch instead? Just to be sure that the other commit won't get garbage collected.

Other than that it LGTM, thanks!

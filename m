From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: make reproducible
Date: Thu, 29 Oct 2020 13:15:14 +0000
Message-ID: <102038.rc514248467@nixpkgs.nixlore.dev>
In-Reply-To: <102038.rc514243699@nixpkgs.nixlore.dev>
References: <102038@nixpkgs.nixlore.dev> <102038.rc514243699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102038#discussion_r514248467
X-GitHub-Login: alyssais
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

Ah, yes. It hadn’t been merged at the time I opened the PR. (I checked the hash, and it didn’t change, btw — didn’t just leave it)

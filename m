From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signalbackup-tools: 20220711 -> 20220810
Date: Thu, 11 Aug 2022 17:42:29 +0000
Message-ID: <185963.rc943753895@nixpkgs.nixlore.dev>
In-Reply-To: <185963.rc943051951@nixpkgs.nixlore.dev>
References: <185963@nixpkgs.nixlore.dev> <185963.rc943051951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185963#discussion_r943753895
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
> @@ -1,30 +1,31 @@
> [...]
> -    "-O3"
> -    "-march=native"
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-platform-checks.patch";
> +      url = "https://github.com/bepaald/signalbackup-tools/compare/20220810..a81baf25b6ba63da7d30d9a239e5b4bbc8d1ab4f.patch";
> +      sha256 = "sha256-i7fuPBil8zB+V3wHHdcbmP79OZoTfG2ZpXPQ3m7X06c=";
> +    })

This patch is not based on that pull request. It was initially when I submitted the pull request but I quickly changed that (see this [diff](https://github.com/NixOS/nixpkgs/compare/578b3919bf1af70ed1198586101bb8ca5df153c1..af1f959f935fb9c34a1fd1135043cbdad302205d)) when the project's author implemented the change himself in a different way (https://github.com/bepaald/signalbackup-tools/commit/a81baf25b6ba63da7d30d9a239e5b4bbc8d1ab4f). 

This patch includes a range of commits since the patch for the relevant commit doesn't cleanly apply without including a couple other trivial commits the author has made since the most recent release.

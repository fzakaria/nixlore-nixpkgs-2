From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signalbackup-tools: 20220711 -> 20220810
Date: Thu, 11 Aug 2022 02:26:57 +0000
Message-ID: <185963.rc943051951@nixpkgs.nixlore.dev>
In-Reply-To: <185963.patch.9077d5e321ca@nixpkgs.nixlore.dev>
References: <185963@nixpkgs.nixlore.dev> <185963.patch.9077d5e321ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185963#discussion_r943051951
X-GitHub-Login: winterqt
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

Please change this to only include [bepaald/signalbackup-tools@`47ff35e` (#73)](https://github.com/bepaald/signalbackup-tools/pull/73/commits/47ff35e85921e109c0d58d89f40fd3a7ef2d44ff) -- probably not worth including the gitignore changes 🙂

From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark packages that never built ok broken
Date: Tue, 06 Dec 2022 21:54:58 +0000
Message-ID: <203997.rc1041500180@nixpkgs.nixlore.dev>
In-Reply-To: <203997.rc1041498713@nixpkgs.nixlore.dev>
References: <203997@nixpkgs.nixlore.dev> <203997.rc1041498713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203997#discussion_r1041500180
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
> @@ -229,5 +228,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://kotatogram.github.io";
>      changelog = "https://github.com/kotatogram/kotatogram-desktop/releases/tag/k{version}";
>      maintainers = with maintainers; [ ilya-fedin ];
> +    # never built on aarch64-darwin since first introduction in nixpkgs
> +    broken = (stdenv.isDarwin && stdenv.isAarch64) || (stdenv.isLinux && stdenv.isAarch64);

My gut feeling says that's not a good idea, but it can be considered.

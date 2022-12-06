From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark packages that never built ok broken
Date: Tue, 06 Dec 2022 21:53:01 +0000
Message-ID: <203997.rc1041498713@nixpkgs.nixlore.dev>
In-Reply-To: <203997.patch.daa50b9e94d0@nixpkgs.nixlore.dev>
References: <203997@nixpkgs.nixlore.dev> <203997.patch.daa50b9e94d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203997#discussion_r1041498713
X-GitHub-Login: SuperSandro2000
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

Not sure if we would want to use stdenv.isAarch64 here only or not

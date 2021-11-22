From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add missing libretro cores
Date: Mon, 22 Nov 2021 03:21:48 +0000
Message-ID: <146958.rc753921545@nixpkgs.nixlore.dev>
In-Reply-To: <146958.patch.0e8e7c819c7d@nixpkgs.nixlore.dev>
References: <146958@nixpkgs.nixlore.dev> <146958.patch.0e8e7c819c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146958#discussion_r753921545
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
> @@ -193,15 +188,12 @@ in
>      meta.platforms = [ "x86_64-linux" "aarch64-linux" ];
>    };
>  
> -  beetle-saturn-hw = mkLibRetroCore {

This core never worked as it should: https://github.com/libretro/libretro-core-info/issues/8. And since RetroArch 1.9.13.2 bump, this also doesn't work at all since the lack of core info.

However I am not sure how to deprecate this core correctly. Maybe we can simply remove it since there shouldn't be many people using it anyway and we already broke compatibility in #146714 :thinking: ?

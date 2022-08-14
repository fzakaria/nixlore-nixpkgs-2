From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppsspp: add SDL and headless
Date: Sun, 14 Aug 2022 01:33:06 +0000
Message-ID: <186441.rc945215697@nixpkgs.nixlore.dev>
In-Reply-To: <186441.patch.a3cdf49dbf54@nixpkgs.nixlore.dev>
References: <186441@nixpkgs.nixlore.dev> <186441.patch.a3cdf49dbf54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186441#discussion_r945215697
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1493,7 +1493,24 @@ with pkgs;
> [...]
>  
> -  ppsspp = libsForQt5.callPackage ../applications/emulators/ppsspp { };
> +  ppsspp-qt = libsForQt5.callPackage ../applications/emulators/ppsspp {
> +    pname = "ppsspp-qt";
> +    enableVulkan = false; # https://github.com/hrydgard/ppsspp/issues/11628
> +  };
> +
> +  ppsspp-sdl = callPackage ../applications/emulators/ppsspp {

After the rebase, write this and the other expressions in the form `ppsspp-sdl = ppsspp.override { . . . };`.

From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroArchCores: remove, retroarchFull: init, retroarch: use fixed paths on "libretro_info_path"
Date: Sat, 20 Nov 2021 00:40:12 +0000
Message-ID: <146714.rc753607228@nixpkgs.nixlore.dev>
In-Reply-To: <146714.patch.cbcd3d6c8588@nixpkgs.nixlore.dev>
References: <146714@nixpkgs.nixlore.dev> <146714.patch.cbcd3d6c8588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146714#discussion_r753607228
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32867,6 +32776,10 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) AppKit Foundation;
>    };
>  
> +  wrapRetroArch = { retroarch }: callPackage ../misc/emulators/retroarch/wrapper.nix {
> +    inherit retroarch;
> +  };
> +
>    retroarch = wrapRetroArch { retroarch = retroarchBare; };

Maybe we could also include a `retroarchFull` derivation that is `retroarch` + all available `libretro` cores. This would make it easier for newbies who are starting on Nix on how to get a working RetroArch setup.

WDYT :thinking: ?

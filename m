From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Thu, 01 Apr 2021 18:57:56 +0000
Message-ID: <118269.rc605879378@nixpkgs.nixlore.dev>
In-Reply-To: <118269.patch.f85acdfaa195@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.patch.f85acdfaa195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r605879378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/hubicfuse/default.nix b/pkgs/tools/filesystems/hubicfuse/default.nix
> @@ -11,6 +11,9 @@ stdenv.mkDerivation rec {
>      sha256 = "1x988hfffxgvqxh083pv3lj5031fz03sbgiiwrjpaiywfbhm8ffr";
>    };
>  
> +  # https://github.com/TurboGit/hubicfuse/pull/159
> +  patches = lib.optional stdenv.isDarwin ./fix-darwin-build.patch;

Can we fetch the patch instead?

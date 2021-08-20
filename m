From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash: upgrade default version to 5
Date: Fri, 20 Aug 2021 02:27:21 +0000
Message-ID: <133495.rc692613151@nixpkgs.nixlore.dev>
In-Reply-To: <133495.patch.d4a3d9009b5c@nixpkgs.nixlore.dev>
References: <133495@nixpkgs.nixlore.dev> <133495.patch.d4a3d9009b5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133495#discussion_r692613151
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10507,20 +10507,20 @@ with pkgs;
> [...]
>    });
> -  bash_5 = lowPrio (callPackage ../shells/bash/5.1.nix {
> +  bash = lowPrio (callPackage ../shells/bash/5.1.nix {
>      binutils = stdenv.cc.bintools;
>    });
> -  bashInteractive_5 = lowPrio (callPackage ../shells/bash/5.1.nix {
> +  # WARNING: this attribute is used by nix-shell so it shouldn't be removed/renamed
> +  bashInteractive = lowPrio (callPackage ../shells/bash/5.1.nix {

This `lowPrio` should be moved from `bashInteractive` (5) to `bashInteractive_4`.

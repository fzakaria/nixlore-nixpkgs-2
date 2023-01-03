From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: add AppImage derivation
Date: Tue, 03 Jan 2023 21:57:45 +0000
Message-ID: <207081.rc1060988228@nixpkgs.nixlore.dev>
In-Reply-To: <207081.patch.1aab9c281fae@nixpkgs.nixlore.dev>
References: <207081@nixpkgs.nixlore.dev> <207081.patch.1aab9c281fae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207081#discussion_r1060988228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37917,7 +37917,11 @@ with pkgs;
> [...]
>    };
>  
> -  golden-cheetah = libsForQt5.callPackage ../applications/misc/golden-cheetah {};
> +  golden-cheetah = golden-cheetah-source;
> +
> +  golden-cheetah-source = libsForQt5.callPackage ../applications/misc/golden-cheetah {};
> +
> +  golden-cheetah-app = callPackage ../applications/misc/golden-cheetah-app {};

Please decide on one packaging method, we don't need both, especially if one is less functional.

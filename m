From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lapce: Disable internal updater
Date: Fri, 23 Jun 2023 03:07:11 +0000
Message-ID: <239274.rc1239273932@nixpkgs.nixlore.dev>
In-Reply-To: <239274.rc1239269744@nixpkgs.nixlore.dev>
References: <239274@nixpkgs.nixlore.dev> <239274.rc1239269744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239274#discussion_r1239273932
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
> @@ -84,6 +84,10 @@ rustPlatform.buildRustPackage rec {
>      };
>    };
>  
> +  patches = [
> +    ./disable-updater.patch

> Or just set `buildNoDefaultFeatures = true;` then enable the required features explicitly.

I agree, I think the nodefaults only applies to the main crate, not the ui feature crate, which counts as a dependency. From some searching, this seems to be a known limitation of default features.

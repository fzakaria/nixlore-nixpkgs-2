From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: add stdenvBootstrapTools to top-level.nix
Date: Tue, 26 Apr 2022 06:10:42 +0000
Message-ID: <168650.rc858311346@nixpkgs.nixlore.dev>
In-Reply-To: <168650.patch.e663518d18e7@nixpkgs.nixlore.dev>
References: <168650@nixpkgs.nixlore.dev> <168650.patch.e663518d18e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168650#discussion_r858311346
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1584,6 +1584,14 @@ with pkgs;
>  
>    brewtarget = libsForQt514.callPackage ../applications/misc/brewtarget { } ;
>  
> +  stdenvBootstrapTools =
> +    let args = { crossSystem = stdenv.hostPlatform.system; }; in

Github seems to have garbage-collected my commit after I squashed the PR.

The addition of this line fixes the ["embarrassing oversight"](https://github.com/NixOS/nixpkgs/pull/168650#issuecomment-1109381005) I referred to.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Wed, 20 Apr 2022 17:56:54 +0000
Message-ID: <169232.rc854409324@nixpkgs.nixlore.dev>
In-Reply-To: <169232.rc852960854@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.rc852960854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r854409324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/uasm/default.nix b/pkgs/development/compilers/uasm/default.nix
> @@ -14,9 +20,23 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-CIbHPKJa60SyJeFgF1Tux7RfJZBChhUVXR7HGa+gCtQ=";
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [

> ignoring the CI checks (that I know it happens sometimes, but we shouldn't).

If I am in a hurry I usually tend to more easily ignore darwin failures. 

> Also, let's say this patch does affect other platforms but is only necessary for Darwin? Should we still apply it globally, having the risk of introducing bugs on all platforms because of one platform (that is known to be problematic in `nixpkgs`)?

I think that depends on the case. Often patches are only for some platform specific code.

---


You can chat me up on matrix if you like.

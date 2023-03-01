From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 01 Mar 2023 08:55:25 +0000
Message-ID: <217585.rc1121366833@nixpkgs.nixlore.dev>
In-Reply-To: <217585.rc1121222227@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev> <217585.rc1121222227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#discussion_r1121366833
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -1,91 +1,53 @@
> [...]
> -    (fetchurl {
> -      name = "aarch64-darwin.patch";
> -      url = "https://github.com/oneapi-src/oneTBB/pull/258/commits/86f6dcdc17a8f5ef2382faaef860cfa5243984fe.patch";
> -      sha256 = "sha256-JXqrFPCb3q1vfxk752tQu7HhApCB4YH2LoVnGRwmspk=";
> +    # Fix/suppress warnings on gcc12.1 from https://github.com/oneapi-src/oneTBB/pull/866
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/oneapi-src/oneTBB/pull/866.patch";
> +      hash = "sha256-zT+tRPnPVGUqKvob0RWjASRm4bPYYLtaaqTzA4EdU/8=";

Yeah, `hash = ` vs `sha256 =` does not make a difference. It's something else: maybe unstable patch generation algorigthm on github's side that `fetchpatch` can't clean up? or maybe the hash was calculated against `fetchurl` before it was converted to `fetchpatch`?

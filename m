From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-sdk: fix build
Date: Sun, 23 Jan 2022 00:26:51 +0000
Message-ID: <156208.rc790198877@nixpkgs.nixlore.dev>
In-Reply-To: <156208.rc790193452@nixpkgs.nixlore.dev>
References: <156208@nixpkgs.nixlore.dev> <156208.rc790193452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156208#discussion_r790198877
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/sdk/default.nix b/pkgs/os-specific/linux/sgx/sdk/default.nix
> @@ -46,6 +46,11 @@ stdenv.mkDerivation rec {
>    '';
>  
>    patches = [
> +    # Fix missing pthread_compat.h
> +    (fetchpatch {
> +      url = "https://github.com/intel/linux-sgx/commit/254b58f922a6bd49c308a4f47f05f525305bd760.patch";
> +      sha256 = "sha256-sHU++K7NJ+PdITx3y0PwstA9MVh10rj2vrLn01N9F4w=";
> +    })

I'm planning on deleting the fork once it's merged. so I would like to keep it as the upstream.

I can add the PR comment though

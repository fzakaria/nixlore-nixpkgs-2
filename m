From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Sun, 16 Aug 2020 15:50:18 +0000
Message-ID: <92708.rc471128070@nixpkgs.nixlore.dev>
In-Reply-To: <92708.patch.be94ded77feb@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.patch.be94ded77feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r471128070
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -11,9 +11,40 @@ stdenv.mkDerivation {
> [...]
>    };
>  
> -  patches = lib.optional stdenv.isDarwin ./dylib.patch;
> +  patches = [
> +    # This patch unbundles the source code and removes the vendored dependencies, allowing us to use our own dependencies.
> +    # This is vital for fixing AArch64 support and also avoiding CVE-2019-12212 and CVE-2019-12214.
> +    (fetchpatch {
> +      name = "CVE-2019-12212.CVE-2019-12214.patch";

I'd call this `unbundle-libs.CVE-2019-12212.CVE-2019-12214.patch`

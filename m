From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] allow fetchpatch everywhere, without restrictions
Date: Fri, 16 Sep 2022 17:47:22 +0000
Message-ID: <188587.rc973262407@nixpkgs.nixlore.dev>
In-Reply-To: <188587.rc972813555@nixpkgs.nixlore.dev>
References: <188587@nixpkgs.nixlore.dev> <188587.rc972813555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188587#discussion_r973262407
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -188,6 +190,17 @@ in
> [...]
> +      fetchpatch = import ../../build-support/fetchpatch/default.nix {
> +        inherit lib;
> +        buildPackages.patchutils_0_3_3 = prevStage.patchutils_0_3_3.override {
> +          forStdenvBootstrap = true;
> +          # the parts of patchutils used by fetchpatch do not
> +          # require perl, so we could eliminate this by patching
> +          # patchutils' build scripts...
> +          perl = bootstrapTools;

The `bootstrapTools` contain a copy of perl.  Mainly because autoconf/automake need it.

I would love to eliminate `perl` from the `bootstrapTools`.  I tried a while back and while it is probably possible it is a very major undertaking.  If it ever were eliminated we could (as my comment explains) apply a small patch to `patchutils` to drop all the parts of it that need perl (`fetchpatch` doesn't use those parts).

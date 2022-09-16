From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] allow fetchpatch everywhere, without restrictions
Date: Fri, 16 Sep 2022 09:10:52 +0000
Message-ID: <188587.rc972813555@nixpkgs.nixlore.dev>
In-Reply-To: <188587.patch.42e4382856c1@nixpkgs.nixlore.dev>
References: <188587@nixpkgs.nixlore.dev> <188587.patch.42e4382856c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188587#discussion_r972813555
X-GitHub-Login: SuperSandro2000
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

I am not sure if bootstrapTools contains anything related to perl. If not then I think it would be cleaner to exclude it like makeWrapper.

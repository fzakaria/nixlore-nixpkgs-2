From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: support running Linux 5.17 on aarch64-darwin
Date: Sun, 20 Mar 2022 21:32:36 +0000
Message-ID: <164908.rc830676038@nixpkgs.nixlore.dev>
In-Reply-To: <164908.patch.c48f8cc1ee47@nixpkgs.nixlore.dev>
References: <164908@nixpkgs.nixlore.dev> <164908.patch.c48f8cc1ee47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164908#discussion_r830676038
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -143,7 +143,12 @@ stdenv.mkDerivation rec {
>      # will still be needed in nix until the macOS SDK reaches 10.13+.
>      ./provide-fallback-for-utimensat.patch
>    ]
> -    ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch;
> +    ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch
> +    # Support Linux 5.17 guests on aarch64-darwin. Remove for v7.0.
> +    ++ lib.optional (stdenv.isDarwin && stdenv.isAarch64) (fetchpatch {

When applying patches, please do so unconditionally, unless that would cause problems for other platforms.  That way, everybody working on the package will be working with the same set of patches, so won't e.g. fail to notice if a patch for another platform no longer applies.

It's still okay to target master, even if the patch is applied for all platforms, because QEMU has very few dependents.

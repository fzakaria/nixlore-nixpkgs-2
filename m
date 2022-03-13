From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudatoolkit: expose compute-sanitizer, nsys utilities
Date: Sun, 13 Mar 2022 20:59:21 +0000
Message-ID: <153542.rc825503165@nixpkgs.nixlore.dev>
In-Reply-To: <153542.patch.fbbc67ab2413@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev> <153542.patch.fbbc67ab2413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542#discussion_r825503165
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -208,6 +214,9 @@ stdenv.mkDerivation rec {
>    # --force-rpath prevents changing RPATH (set above) to RUNPATH.
>    postFixup = ''
>      addOpenGLRunpath --force-rpath {$out,$lib}/lib/lib*.so
> +    ${lib.optionalString (lib.versionAtLeast version "11") ''
> +      addOpenGLRunpath $out/bin/compute-sanitizer

Does nsys not need `addOpenGLRunpath` as well?

Btw, I wonder if `addOpenGLRunpath $out/bin/*` would be smart enough to do the right thing?

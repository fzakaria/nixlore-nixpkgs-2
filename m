From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 19:43:41 +0000
Message-ID: <225661.rc1164567384@nixpkgs.nixlore.dev>
In-Reply-To: <225661.patch.ad0606288bde@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev> <225661.patch.ad0606288bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164567384
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/stdenv.nix b/pkgs/development/compilers/cudatoolkit/stdenv.nix
> @@ -1,17 +1,27 @@
> [...]
> +      # the same stdenv that the rest of nixpkgs uses.
> +      # We currently do not try to support anything other than gcc and linux.
> +      libcxx = nixpkgsCompatibleLibstdcxx;
> +    };
> +  cudaStdenv = overrideCC stdenv cc;
> +in
> +cudaStdenv // {
> +  inherit nixpkgsCompatibleLibstdcxx;

I think it'd be better to use `.overrideAttrs` and `passthru` (on `cc` since this is really a property of `cc`?) here instead of manually adding to the stdenv's attrset; with the above, `nixpkgsCompatibleLibstdcxx` won't be preserved if users of `backendStdenv` apply their own `.override{,Attrs,Derivation}`s.

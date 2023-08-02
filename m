From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Wed, 02 Aug 2023 09:16:21 +0000
Message-ID: <240498.rc1281632611@nixpkgs.nixlore.dev>
In-Reply-To: <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1281632611
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/extension.nix b/pkgs/development/compilers/cudatoolkit/redist/extension.nix
> @@ -1,33 +1,139 @@
> [...]
> +      # features : Attr Set (String PackageFeatureAttrs)
> +      features = processManifest ./manifests/redistrib_features_${fullCudaVersion}.json;
> +      # manifest : Attr Set (String PackageAttrs)
> +      manifest = processManifest ./manifests/redistrib_${fullCudaVersion}.json;
> +    };
> +
> +  # Function to build a single redist package
> +  buildRedistPackage = callPackage ./build-cuda-redist-package.nix { };

Just to be clear, this does make `{ lib, stdenv, ...}` overridable, as opposed to `{pname, ...}` (which it did before)?

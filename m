From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Fri, 25 Aug 2023 03:57:45 +0000
Message-ID: <240498.rc1305105232@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1304393650@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1304393650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1305105232
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/extension.nix b/pkgs/development/compilers/cudatoolkit/redist/extension.nix
> @@ -1,33 +1,139 @@
> [...]
> +      # fullCudaVersion : String
> +      fullCudaVersion = cudaVersionMap.${cudaVersion};
> +    in
> +    {
> +      # features : Attr Set (String PackageFeatureAttrs)
> +      features = processManifest ./manifests/redistrib_features_${fullCudaVersion}.json;
> +      # manifest : Attr Set (String PackageAttrs)
> +      manifest = processManifest ./manifests/redistrib_${fullCudaVersion}.json;

Oof, yeah I'm not sure. I haven't considered that case, but I think it's worth tracking in an issue.

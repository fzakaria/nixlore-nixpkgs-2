From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: fix evaluation with Nix 2.3
Date: Fri, 06 Oct 2023 12:09:23 +0000
Message-ID: <259365.rc1348636960@nixpkgs.nixlore.dev>
In-Reply-To: <259365.patch.5144dc266996@nixpkgs.nixlore.dev>
References: <259365@nixpkgs.nixlore.dev> <259365.patch.5144dc266996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259365#discussion_r1348636960
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/extension.nix b/pkgs/development/compilers/cudatoolkit/redist/extension.nix
> @@ -89,9 +89,9 @@ let
>      in
>      {
>        # features : Attr Set (String PackageFeatureAttrs)
> -      features = processManifest ./manifests/redistrib_features_${fullCudaVersion}.json;
> +      features = processManifest "./manifests/redistrib_features_${fullCudaVersion}.json";

```suggestion
      features = processManifest (./manifests + "/redistrib_features_${fullCudaVersion}.json");
```

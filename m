From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Sun, 07 Jan 2024 14:55:58 +0000
Message-ID: <190129.rc1444020697@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc1443904019@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc1443904019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1444020697
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/8.0/default.nix b/pkgs/development/compilers/dotnet/sdk/8.0/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +}: callPackage ../generic.nix {} {
> +  releaseManifest = ./release.json;
> +  sha256 = "sha256-pLtgOuFacpKpsltspY5Eza0ePcKjPcuM/TROAIh+fbI=";
> +  prepDepsFile = ./prep-deps.nix;
> +  buildDepsFile = ./build-deps.nix;
> +  bootstrapSdk = dotnetCorePackages.sdk_8_0 // {
> +    artifacts = stdenvNoCC.mkDerivation rec {
> +      name = "Private.SourceBuilt.Artifacts.8.0.100-rc.2.23502.1.centos.8-x64";

It was meant to match what's in the repo [1].  In theory we could use our own build of this if we had previous versions packaged.

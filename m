From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] famistudio: init source-built version
Date: Sun, 03 Dec 2023 19:04:47 +0000
Message-ID: <243238.rc1413184176@nixpkgs.nixlore.dev>
In-Reply-To: <243238.patch.4545b437755a@nixpkgs.nixlore.dev>
References: <243238@nixpkgs.nixlore.dev> <243238.patch.4545b437755a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243238#discussion_r1413184176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/famistudio/default.nix b/pkgs/applications/audio/famistudio/default.nix
> @@ -1,59 +1,111 @@
> [...]
> +  postPatch = let
> +    libname = library: "${library}${stdenv.hostPlatform.extensions.sharedLibrary}";
> +    buildNativeWrapper = args: callPackage ./build-native-wrapper.nix (args // {
> +      inherit version src;
> +      sourceRoot = "${src.name}/ThirdParty/${args.depname}";
> +    });
> +    nativeWrapperToReplaceFormat = args: let
> +      libPrefix = if stdenv.hostPlatform.isLinux then "lib" else "";

```suggestion
      libPrefix = lib.optionalString stdenv.hostPlatform.isLinux "lib";
```

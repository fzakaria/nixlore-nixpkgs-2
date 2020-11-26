From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 26 Nov 2020 12:01:31 +0000
Message-ID: <105026.rc530981367@nixpkgs.nixlore.dev>
In-Reply-To: <105026.patch.a7bcb6b93683@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.patch.a7bcb6b93683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r530981367
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -48,7 +48,9 @@ in lib.init bootStages ++ [
>        # Prior overrides are surely not valid as packages built with this run on
>        # a different platform, and so are disabled.
>        overrides = _: _: {};
> -      extraBuildInputs = [ ]; # Old ones run on wrong platform
> +      extraBuildInputs = [ ] # Old ones run on wrong platform
> +         ++ lib.optionals hostPlatform.isDarwin [ buildPackages.targetPackages.darwin.apple_sdk.frameworks.CoreFoundation ]

This is something I have found no good solution for, I'm hoping I missed something obvious. This step defines the stdenv that produces `targetPackages`, so including a dependency package from `targetPackages` is trivially infinite recursion. In the Darwin stdenv it's easy to build things on a different stage and use them in a later stage, since all platforms are the same. However when cross compiling the adjacent stages are quite rigid. The only way this isn't infinite recursion is by overriding `extraBuildInputs = [ ]` for `stdenvNoCC`, and using that to build `CoreFoundation`.

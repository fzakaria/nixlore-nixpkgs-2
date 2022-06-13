From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Mon, 13 Jun 2022 19:45:07 +0000
Message-ID: <176152.rc896075089@nixpkgs.nixlore.dev>
In-Reply-To: <176152.patch.0fdc72b7e94f@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev> <176152.patch.0fdc72b7e94f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#discussion_r896075089
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -522,6 +514,15 @@ stdenv.mkDerivation {
> [...]
>  
> +    ##
> +    ## General Clang support
> +    ## Needs to go after ^ because the for loop eats \n and makes this file an invalid script
> +    ##
> +    + optionalString isClang ''
> +      export defaultTarget=${targetPlatform.config}
> +      substituteAll ${./add-clang-cflags-before.sh} $out/nix-support/add-local-cflags-before.sh

```suggestion
      substituteAll ${./default-target-cflags-before.sh} $out/nix-support/default-target-cflags-before.sh
```

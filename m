From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Wed, 14 Sep 2022 22:25:43 +0000
Message-ID: <189539.rc971347778@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r971347778
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8334,6 +8334,12 @@ with pkgs;
>    nodejs_latest = nodejs-18_x;
>    nodejs-slim_latest = nodejs-slim-18_x;
>  
> +  buildNpmPackage = callPackage ../build-support/node/build-npm-package { };
> +
> +  inherit (callPackage ../build-support/node/fetch-npm-deps {
> +    inherit (darwin.apple_sdk.frameworks) Security;

Any chance we can use `apple_sdk_11`? IIRC an attempt is being made to use that as much as possible.

From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Thu, 15 Sep 2022 13:56:38 +0000
Message-ID: <189539.rc972021677@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc971347778@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc971347778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r972021677
X-GitHub-Login: winterqt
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

There is no need for this, and I am not aware of any effort like that -- we should only use it when needed.

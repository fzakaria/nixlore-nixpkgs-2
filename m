From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_5: 5.2.0 -> 5.3.2
Date: Mon, 21 Nov 2022 20:03:23 +0000
Message-ID: <200033.rc1028469336@nixpkgs.nixlore.dev>
In-Reply-To: <200033.rc1016956159@nixpkgs.nixlore.dev>
References: <200033@nixpkgs.nixlore.dev> <200033.rc1016956159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200033#discussion_r1028469336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16367,7 +16367,7 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) CoreServices;
>    };
>  
> -  buildBazelPackage = callPackage ../build-support/build-bazel-package { };
> +  buildBazelPackage = (if stdenv.isDarwin then darwin.apple_sdk_11_0.callPackage else callPackage) ../build-support/build-bazel-package { };

The callPackage is a wrapper that for linux is a noop.

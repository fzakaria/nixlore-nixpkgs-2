From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_5: 5.2.0 -> 5.3.2
Date: Mon, 21 Nov 2022 21:00:35 +0000
Message-ID: <200033.rc1028510952@nixpkgs.nixlore.dev>
In-Reply-To: <200033.rc1016956159@nixpkgs.nixlore.dev>
References: <200033@nixpkgs.nixlore.dev> <200033.rc1016956159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200033#discussion_r1028510952
X-GitHub-Login: divanorama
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

I don't doubt that it currently works either way. But I can imagine there being a darwin.apple_sdk_11_0 wrapper, and say openbsd.something-something or whatever that own act only on their specific systems and usecases. And then which should be used if package needs both tweaks, not sure how to compose them. And not sure how to improve readability for default case, we aren't going to use apple_sdk on linux, but just looking at `darwin.apple_sdk_11_0.callPackage` there could be impression that we would / that it is a darwin-only package.

But anyway, I applied the suggestion and this general improvements stuff goes a little beyond the scope of bazel_5 version bump :slightly_smiling_face:

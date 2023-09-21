From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Thu, 21 Sep 2023 13:18:09 +0000
Message-ID: <255998.rc1333042128@nixpkgs.nixlore.dev>
In-Reply-To: <255998.rc1332280437@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev> <255998.rc1332280437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#discussion_r1333042128
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -395,18 +418,30 @@ let
> [...]
> -      aarch64-linux = "sha256-z2d45fqHz5HW+qkv3fR9hMg3sEwUzJfxF54vng85bHk=";
> -      x86_64-darwin = "sha256-AAvuz8o6ZRkaSYMgaep74lDDQcxOupDCX4vRaK/jnCU=";
> -      aarch64-darwin = "sha256-kexRSvfQqb92ZRuUqAO070RnUUBidAqghiA7Y8do9vc=";
> +        then "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
> +        else "sha256-bMo7tUxeAYMFXcrgv3WDlvxaeiP0jWo0rn8yg78mXDU=";
> +      aarch64-linux = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
> +      x86_64-darwin = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
> +      aarch64-darwin = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";

Sure. I'm open to ideas how to efficiently acquire the deps hashes for all the platforms. I was able to grab one from ofborg once (https://github.com/NixOS/nixpkgs/pull/255998/commits/063c4e881af3c41fea58161fb6159d45a6b121c0), but that one is invalidated through moving to more syslibs by now, and since then, ofborg always fails due to exceeding the 3600s limit before even reaching `tensorflow`.

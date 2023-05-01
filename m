From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdks: init with 11.1, 11.3, 12.1, 12.3, 13.1, and 13.3
Date: Mon, 01 May 2023 13:13:16 +0000
Message-ID: <229210.rc1181563374@nixpkgs.nixlore.dev>
In-Reply-To: <229210.rc1181562433@nixpkgs.nixlore.dev>
References: <229210@nixpkgs.nixlore.dev> <229210.rc1181562433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229210#discussion_r1181563374
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-13/default.nix b/pkgs/os-specific/darwin/apple-sdk-13/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    if stdenv.isAarch64 then stdenv
> +    else
> +      (overrideCC stdenv cc).override {
> +        targetPlatform = stdenv.targetPlatform // {
> +          darwinMinVersion = "10.12";
> +          darwinSdkVersion = "13.3";
> +        };
> +      };

> because it would be getting an 11.0 SDK `stdenv` with 13.3 SDK frameworks.

Perhaps something like `darwin.apple_sdk_13_3.callPackage`?

From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdks: init with 11.1, 11.3, 12.1, 12.3, 13.1, and 13.3
Date: Mon, 01 May 2023 13:14:06 +0000
Message-ID: <229210.rc1181563765@nixpkgs.nixlore.dev>
In-Reply-To: <229210.rc1181381195@nixpkgs.nixlore.dev>
References: <229210@nixpkgs.nixlore.dev> <229210.rc1181381195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229210#discussion_r1181563765
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -33,8 +33,12 @@ makeScopeWithSplicing (generateSplicesForMkScope "darwin") (_: {}) (spliced: spl
> [...]
>    apple_sdk_11_0 = pkgs.callPackage ../os-specific/darwin/apple-sdk-11.0 { };
>  
> +  # macOS 13.3 SDK
> +  apple_sdk_13_3 = pkgs.callPackage ../os-specific/darwin/apple-sdk-13 { };
> +
>    # Pick an SDK
> -  apple_sdk = if stdenv.hostPlatform.isAarch64 then apple_sdk_11_0 else apple_sdk_10_12;
> +  apple_sdk = apple_sdk_13_3;

Whether to bump the default SDK should be a separate PR. Going to 13.3 might be a little too aggressive (especially for users who haven’t updated to or can’t update to 13.3).

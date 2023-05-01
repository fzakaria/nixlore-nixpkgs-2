From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdks: init with 11.1, 11.3, 12.1, 12.3, 13.1, and 13.3
Date: Mon, 01 May 2023 15:50:02 +0000
Message-ID: <229210.rc1181673022@nixpkgs.nixlore.dev>
In-Reply-To: <229210.rc1181562433@nixpkgs.nixlore.dev>
References: <229210@nixpkgs.nixlore.dev> <229210.rc1181562433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229210#discussion_r1181673022
X-GitHub-Login: ConnorBaker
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

Made those changes for the 13.3 SDK, but I can make them for the 11.0 SDK if you feel it wouldn't be out of scope.

Also added some general questions I had as TODOs:

https://github.com/NixOS/nixpkgs/pull/229210/commits/a80d48e2d5d137d001b0673e726081a4f4244417#diff-5b60d4457dd97671b469283ed86615b062fc1eeb634ba9331a8cd1e7a1d46366R67-R77

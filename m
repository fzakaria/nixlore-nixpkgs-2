From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: generate frameworks.nix
Date: Tue, 18 Oct 2022 09:40:21 +0000
Message-ID: <196197.rc997970685@nixpkgs.nixlore.dev>
In-Reply-To: <196197.rc996376536@nixpkgs.nixlore.dev>
References: <196197@nixpkgs.nixlore.dev> <196197.rc996376536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196197#discussion_r997970685
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/apple_sdk.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/apple_sdk.nix
> @@ -152,30 +152,86 @@ in rec {
> [...]
> +      QTKit                   = { inherit CoreMedia CoreMediaIO MediaToolbox VideoToolbox; };
> +      Quartz                  = { inherit QTKit; };
> +      QuartzCore              = { inherit ApplicationServices CoreImage CoreVideo Metal OpenCL libobjc; };
> +      Security                = { inherit IOKit libDER; };
> +      TWAIN                   = { inherit Carbon; };
> +      VideoDecodeAcceleration = { inherit CoreVideo; };
> +      WebKit                  = { inherit ApplicationServices Carbon libobjc; };
> +    };

To add to this, I think when we add other SDK versions, we should maybe try starting without these manual dependencies. For the 11.0 SDK, that could be trouble because it's the base for `aarch64-darwin` stdenv. But any other SDK version will likely be a per-package opt-in situation, and we can reintroduce manual dependencies as we find them.

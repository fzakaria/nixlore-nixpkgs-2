From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: generate frameworks.nix
Date: Sun, 16 Oct 2022 05:30:55 +0000
Message-ID: <196197.rc996391439@nixpkgs.nixlore.dev>
In-Reply-To: <196197.rc996376536@nixpkgs.nixlore.dev>
References: <196197@nixpkgs.nixlore.dev> <196197.rc996376536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196197#discussion_r996391439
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

These are the difference between the generated set and old set. So everything in the old `frameworks.nix` the generator could not find. (I did this manually because we only have to do it once, in theory.)

I think each of those requires some investigation to see if they are still needed. But for now I thought let's not remove anything to prevent breakage elsewhere.

From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Wed, 11 Aug 2021 16:47:53 +0000
Message-ID: <126411.rc687005623@nixpkgs.nixlore.dev>
In-Reply-To: <126411.rc684865648@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.rc684865648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r687005623
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19471,6 +19471,8 @@ in
>    };
>  
>    pulseaudio = callPackage ../servers/pulseaudio ({
> +    inherit (darwin) Libc;
> +    inherit (darwin.apple_sdk) sdk;

Thanks for pointing this out. I think we're in luck. `libpulseaudio` doesn't actually seem to require the SDK, Libc and the frameworks suffice to build it.

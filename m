From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Mon, 09 Aug 2021 01:48:58 +0000
Message-ID: <126411.rc684865648@nixpkgs.nixlore.dev>
In-Reply-To: <126411.patch.0cc7659ea970@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.patch.0cc7659ea970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r684865648
X-GitHub-Login: emilytrau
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

`darwin.apple_sdk.sdk` doesn't exist on aarch64. I ran into this issue in #131791

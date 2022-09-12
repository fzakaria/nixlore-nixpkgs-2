From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Mon, 12 Sep 2022 18:52:31 +0000
Message-ID: <189977.rc968801679@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.e23a97700f4e@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.e23a97700f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r968801679
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/apple_sdk.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/apple_sdk.nix
> @@ -163,6 +171,15 @@ in rec {
>  
>      # Seems to be appropriate given https://developer.apple.com/forums/thread/666686
>      JavaVM = super.JavaNativeFoundation;
> +
> +    CoreVideo = lib.overrideDerivation super.CoreVideo (drv: {
> +      installPhase = drv.installPhase + ''
> +        # When used as a module, complains about a missing import for
> +        # Darwin.C.stdint. Apparently fix in later SDKs.

```suggestion
        # Darwin.C.stdint. Apparently fixed in later SDKs.
```

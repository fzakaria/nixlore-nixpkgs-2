From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeezelite: add darwin support
Date: Sun, 21 May 2023 12:24:52 +0000
Message-ID: <232452.rc1199756789@nixpkgs.nixlore.dev>
In-Reply-To: <232452.patch.524f06e386af@nixpkgs.nixlore.dev>
References: <232452@nixpkgs.nixlore.dev> <232452.patch.524f06e386af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232452#discussion_r1199756789
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34148,9 +34148,15 @@ with pkgs;
> [...]
>  
> -  squeezelite = callPackage ../applications/audio/squeezelite { audioBackend = "alsa"; };
> +  squeezelite = darwin.apple_sdk_11_0.callPackage ../applications/audio/squeezelite {
> +    inherit (darwin.apple_sdk.frameworks) CoreVideo VideoDecodeAcceleration CoreAudio AudioToolbox AudioUnit Carbon;
> +  };
> +
> +  squeezelite-pulse = darwin.apple_sdk_11_0.callPackage ../applications/audio/squeezelite {
> +    inherit (darwin.apple_sdk.frameworks) CoreVideo VideoDecodeAcceleration CoreAudio AudioToolbox AudioUnit Carbon;

```suggestion
    inherit (darwin.apple_sdk_11_0.frameworks) CoreVideo VideoDecodeAcceleration CoreAudio AudioToolbox AudioUnit Carbon;
```

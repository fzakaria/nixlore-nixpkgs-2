From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fire: init at 1.0.0.3
Date: Fri, 23 Sep 2022 16:56:26 +0000
Message-ID: <188515.rc978878669@nixpkgs.nixlore.dev>
In-Reply-To: <188515.patch.15f87877f129@nixpkgs.nixlore.dev>
References: <188515@nixpkgs.nixlore.dev> <188515.patch.15f87877f129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188515#discussion_r978878669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fire/default.nix b/pkgs/applications/audio/fire/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +    DiscRecording
> +    CoreAudioKit
> +  ];
> +
> +  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin (toString [
> +    # Fails to find fp.h on its own
> +    "-isystem ${CoreServices}/Library/Frameworks/CoreServices.framework/Versions/Current/Frameworks/CarbonCore.framework/Versions/Current/Headers/"
> +  ]);

```suggestion
  # Fails to find fp.h on its own
  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-isystem ${CoreServices}/Library/Frameworks/CoreServices.framework/Versions/Current/Frameworks/CarbonCore.framework/Versions/Current/Headers/";
```

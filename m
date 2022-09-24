From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fire: init at 1.0.0.3
Date: Sat, 24 Sep 2022 17:32:54 +0000
Message-ID: <188515.rc979279431@nixpkgs.nixlore.dev>
In-Reply-To: <188515.rc978878247@nixpkgs.nixlore.dev>
References: <188515@nixpkgs.nixlore.dev> <188515.rc978878247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188515#discussion_r979279431
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fire/default.nix b/pkgs/applications/audio/fire/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin (toString [
> +    # Fails to find fp.h on its own
> +    "-isystem ${CoreServices}/Library/Frameworks/CoreServices.framework/Versions/Current/Frameworks/CarbonCore.framework/Versions/Current/Headers/"
> +  ]);
> +
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +
> +  # JUCE handles installation during buildPhase

It's abit messier IMO, but done.

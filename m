From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaka-packager: init at 2.6.1
Date: Sun, 27 Aug 2023 20:44:48 +0000
Message-ID: <231366.rc1306720363@nixpkgs.nixlore.dev>
In-Reply-To: <231366.rc1298704218@nixpkgs.nixlore.dev>
References: <231366@nixpkgs.nixlore.dev> <231366.rc1298704218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231366#discussion_r1306720363
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shaka-packager/default.nix b/pkgs/applications/video/shaka-packager/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  dontUnpack = true;
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -m755 -D $src $out/bin/packager

I'm not sure if it's the ~best way to check for existing clashes are, but FWIW `nix run github:mic92/nix-index-database /bin/packager` doesn't indicate any.

Edit: I'm reading Anderson's general approval a few minutes ago as agreeing that this is acceptable as-is.

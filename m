From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lm4tools: init at 0.1.3
Date: Sat, 10 Jun 2023 13:22:15 +0000
Message-ID: <175052.rc1225359988@nixpkgs.nixlore.dev>
In-Reply-To: <175052.patch.fe9e25a11aa7@nixpkgs.nixlore.dev>
References: <175052@nixpkgs.nixlore.dev> <175052.patch.fe9e25a11aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175052#discussion_r1225359988
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/lm4tools/default.nix b/pkgs/development/embedded/lm4tools/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +    license      = with licenses; [ gpl2Plus bsd3 ];
> +    maintainers  = with lib.maintainers; [ rrbutani ];
> +    mainProgram  = "lm4flash";
> +    platforms    = with lib.platforms; unix ++ windows;
> +    badPlatforms = with lib.systems.inspect; [
> +      # `libusb1` doesn't appear to produce DLLs; we get runtime errors when
> +      # not linking statically.
> +      { isStatic = false; parsed = patterns.isWindows; }

Interesting! Are you sure this produces a valid Nix list of badPlatforms?

From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaac: init at 1.0-beta182
Date: Fri, 14 Jul 2023 01:48:24 +0000
Message-ID: <242764.rc1263204786@nixpkgs.nixlore.dev>
In-Reply-To: <242764.rc1263061261@nixpkgs.nixlore.dev>
References: <242764@nixpkgs.nixlore.dev> <242764.rc1263061261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242764#discussion_r1263204786
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/yaac/default.nix b/pkgs/applications/radio/yaac/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    url = "https://www.ka2ddo.org/ka2ddo/YAAC.zip";
> +    hash = "sha256-15oH+I/ACbcHQ6bMohKoO1+GKDu8ThkjKTKN0JIHty8=";
> +    stripRoot = false;
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  # TODO: Make Desktop Icon

Not sure of the best way to achieve it. 

There's a 32 and 64 ico file in the images dir in the output, I just haven't had much luck in creating it with the makeDesktopItem/copyDesktopItems hooks in my limited attempts at it. Also not sure of disposing of them when the package is removed, I've had some nix-env app icons installed that persist after uninstall.

The binary created is mostly what's used but a desktop icon is just a nice to have.

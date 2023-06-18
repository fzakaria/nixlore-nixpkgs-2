From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Sun, 18 Jun 2023 22:12:56 +0000
Message-ID: <216003.rc1233394445@nixpkgs.nixlore.dev>
In-Reply-To: <216003.rc1215048916@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.rc1215048916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1233394445
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DINPUTLEAP_REVISION=${builtins.substring 0 8 src.rev}"
> +  ] ++ lib.optional (libei != null) "-DINPUTLEAP_BUILD_LIBEI=ON";
> +
> +  dontWrapGApps = true;
> +
> +  # Arguments to be passed to `makeWrapper`, only used by qt5’s mkDerivation

I found it useful. I started the original version of my Input Leap derivation, with @KoviRobi's help later on. I don't have any objections to it being removed, but I do wonder if it's worth leaving it there for future maintainers.

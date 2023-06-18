From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Sun, 18 Jun 2023 22:08:41 +0000
Message-ID: <216003.rc1233393774@nixpkgs.nixlore.dev>
In-Reply-To: <216003.rc1215048916@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.rc1215048916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1233393774
X-GitHub-Login: Twey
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

I guess at least the original author (@shymega or @KoviRobi?) found this comment worthwhile.

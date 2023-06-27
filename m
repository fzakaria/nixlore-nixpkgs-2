From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Tue, 27 Jun 2023 22:23:17 +0000
Message-ID: <216003.rc1244431175@nixpkgs.nixlore.dev>
In-Reply-To: <216003.rc1239085277@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.rc1239085277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1244431175
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  buildInputs = [
> +    curl qtbase avahi
> +    libX11 libXext libXtst libXinerama libXrandr libXdmcp libICE libSM
> +  ] ++ lib.optionals withLibei [ libei libportal ];
> +
> +  cmakeFlags = [
> +    "-DINPUTLEAP_REVISION=${builtins.substring 0 8 src.rev}"
> +  ] ++ lib.optional (libei != null) "-DINPUTLEAP_BUILD_LIBEI=ON";

Good catch, thanks.

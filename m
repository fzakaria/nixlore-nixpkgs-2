From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zod: 2011-03-18 -> 2011-09-06
Date: Mon, 17 May 2021 14:59:34 +0000
Message-ID: <123180.rc633608532@nixpkgs.nixlore.dev>
In-Reply-To: <123180.patch.a75e32a0d077@nixpkgs.nixlore.dev>
References: <123180@nixpkgs.nixlore.dev> <123180.patch.a75e32a0d077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123180#discussion_r633608532
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/zod/default.nix b/pkgs/games/zod/default.nix
> @@ -1,46 +1,104 @@
> [...]
> -    description = "Multiplayer remake of ZED";
> -    homepage = "http://zod.sourceforge.net/";
> -    license = lib.licenses.gpl3Plus; /* Says the web */
> +  zod_engine = stdenv.mkDerivation rec {
> +    inherit name version src nativeBuildInputs buildInputs hardeningDisable NIX_LDFLAGS;
> +    pname = "${name}-engine";
> +    preBuild = "cd zod_src";
> +    makeFlags = [  "-j6" ];

Please find a way to set this to the value honoring the system's settings.

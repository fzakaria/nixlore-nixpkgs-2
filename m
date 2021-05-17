From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zod: 2011-03-18 -> 2011-09-06
Date: Mon, 17 May 2021 15:00:24 +0000
Message-ID: <123180.rc633609300@nixpkgs.nixlore.dev>
In-Reply-To: <123180.patch.a75e32a0d077@nixpkgs.nixlore.dev>
References: <123180@nixpkgs.nixlore.dev> <123180.patch.a75e32a0d077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123180#discussion_r633609300
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/zod/default.nix b/pkgs/games/zod/default.nix
> @@ -1,46 +1,104 @@
> [...]
> +      wrapProgram $out/bin/zod --run "cd ${zod_assets}/usr/lib/commander-zod"
> +    '';
> +  };
> +  zod_map_editor = stdenv.mkDerivation rec {
> +    inherit name version src nativeBuildInputs buildInputs hardeningDisable NIX_LDFLAGS;
> +    pname = "${name}-map_editor";
> +    preBuild = "cd zod_src";
> +    makeFlags = [ "map_editor" "-j6" ];

Same here.

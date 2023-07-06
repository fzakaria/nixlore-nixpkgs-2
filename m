From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.geonames: init at 0.3.0
Date: Thu, 06 Jul 2023 06:26:45 +0000
Message-ID: <241259.rc1253990935@nixpkgs.nixlore.dev>
In-Reply-To: <241259.rc1253831261@nixpkgs.nixlore.dev>
References: <241259@nixpkgs.nixlore.dev> <241259.rc1253831261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241259#discussion_r1253990935
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/geonames/default.nix b/pkgs/desktops/lomiri/development/geonames/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    "-DWANT_DOC=${lib.boolToString withDocumentation}"
> +    "-DWANT_DEMO=${lib.boolToString withExamples}"
> +    "-DWANT_TESTS=${lib.boolToString finalAttrs.doCheck}"
> +    # Keeps finding & using glib-compile-resources from buildInputs otherwise
> +    "-DCMAKE_PROGRAM_PATH=${lib.makeBinPath [ buildPackages.glib.dev ]}"

Without this, it still picks up the one from `buildInputs` instead of `nativeBuildInputs`.

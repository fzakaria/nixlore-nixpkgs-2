From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDartPackage: init, dart-sass: init at 1.26.10
Date: Fri, 31 Jul 2020 18:33:15 +0000
Message-ID: <92814.rc463767945@nixpkgs.nixlore.dev>
In-Reply-To: <92814.rc463266315@nixpkgs.nixlore.dev>
References: <92814@nixpkgs.nixlore.dev> <92814.rc463266315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92814#discussion_r463767945
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/default.nix b/pkgs/build-support/dart/default.nix
> @@ -0,0 +1,167 @@
> [...]
> +    let depsPname = "${pname}-deps";
> +    in (stdenv.mkDerivation rec {
> +      pname = depsPname;
> +      inherit version src srcs;
> +
> +      nativeBuildInputs = [ dart ];
> +
> +      phases = "unpackPhase patchPhase buildPhase installPhase";

Can we also update the documentation to mention the deprecation? https://nixos.org/nixpkgs/manual/#ssec-controlling-phases

From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitoolPackages.new-engine: A62 -> A71
Date: Sun, 04 May 2025 18:50:43 +0000
Message-ID: <240420.rc2072683656@nixpkgs.nixlore.dev>
In-Reply-To: <240420.rc2072581063@nixpkgs.nixlore.dev>
References: <240420@nixpkgs.nixlore.dev> <240420.rc2072581063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240420#discussion_r2072683656
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/uefitool/new-engine.nix b/pkgs/tools/system/uefitool/new-engine.nix
> @@ -0,0 +1,38 @@
> [...]
> +  fetchFromGitHub,
> +  qtbase,
> +  cmake,
> +  wrapQtAppsHook,
> +  zip,
> +}:
> +
> +stdenv.mkDerivation rec {

Don't use `let ... in`, that one is terrible for overrides. `rec` is still fine if finalAttrs is unavailable.

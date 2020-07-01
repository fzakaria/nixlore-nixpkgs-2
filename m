From: "saulecabrera" <saulecabrera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asls: init at 0.4.0
Date: Wed, 01 Jul 2020 17:40:39 +0000
Message-ID: <91133.rc448519174@nixpkgs.nixlore.dev>
In-Reply-To: <91133.rc448454911@nixpkgs.nixlore.dev>
References: <91133@nixpkgs.nixlore.dev> <91133.rc448454911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91133#discussion_r448519174
X-GitHub-Login: saulecabrera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/asls/default.nix b/pkgs/development/tools/misc/asls/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "asls";
> +  version = "0.3.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/saulecabrera/asls/releases/download/v0.3.0/bin.tar.gz";
> +    sha256 = "01d6v79zqw62pkv33km090nyn78zxr0vs3yvnw24ykysvqjyaqd3";
> +  };

Two main reasons why I went with this approach:

- The available tools for the BEAM seem to have several drawbacks not suited for this package:
   - `buildHex`: requires the package to be published in https://hex.pm/ which is not the case for `asls`
   - `buildMix`: requires the package to be a library,` asls `is  an application (BEAM CLI application)
- The other option is to run `mix` commands  during the build phase, that works and that was my initial approach, but that breaks sandboxing (a similar case can be found in this thread: https://discourse.nixos.org/t/question-about-packaging-elixirls/4056)

Until there is a more mature built-in approach I believe this is the most straightforward way in this particular case.

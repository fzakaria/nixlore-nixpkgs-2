From: "cwyc" <cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gdk-pixbuf: multiple module files
Date: Thu, 02 Jun 2022 21:13:15 +0000
Message-ID: <153275.rc888418475@nixpkgs.nixlore.dev>
In-Reply-To: <153275.rc882037898@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev> <153275.rc882037898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275#discussion_r888418475
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
> @@ -64,6 +68,33 @@ makeSetupHook {
> [...]
> +      mock-pixbuf-module = stdenv.mkDerivation {
> +        name = "mock-gdk-pixbuf-module";
> +        outputs = ["out" "lib"];
> +        dontUnpack = true;
> +        buildPhase = ''
> +          mkdir -p $out
> +          mkdir -p $lib/$(dirname ${gdk-pixbuf.cacheFile})
> +          touch $lib/${gdk-pixbuf.cacheFile}

I think they should be separate, since the sample-project is wrapped by the setup hook and the mock loader is an input for the wrapper.

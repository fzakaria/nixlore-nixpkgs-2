From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gdk-pixbuf: multiple module files
Date: Wed, 25 May 2022 19:28:05 +0000
Message-ID: <153275.rc882037898@nixpkgs.nixlore.dev>
In-Reply-To: <153275.patch.86b36ddedfac@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev> <153275.patch.86b36ddedfac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275#discussion_r882037898
X-GitHub-Login: jtojnar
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

To clean this up, it might be nice to move this to the `sample-project` and then use `installFlags = [ "loaders.cache" ];`.

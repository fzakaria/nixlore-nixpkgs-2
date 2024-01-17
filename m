From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Wed, 17 Jan 2024 23:12:45 +0000
Message-ID: <257733.rc1456604794@nixpkgs.nixlore.dev>
In-Reply-To: <257733.rc1456525504@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.rc1456525504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1456604794
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tachidesk-server/package.nix b/pkgs/by-name/ta/tachidesk-server/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  buildCommand = ''
> +    makeWrapper ${jdk}/bin/java $out/bin/tachidesk-server \
> +      --add-flags "-Dsuwayomi.tachidesk.config.server.initialOpenInBrowserEnabled=false -jar $src"
> +  '';

> Just making sure, was there a good reason for the choice of `buildCommand` over `buildPhase`? This seems to disable all other phases, making overrides with extensions to `patchPhase` or `buildPhase` completely useless without warning.
> 
> Quoting the [nixpkgs manual about stdenv phases](https://nixos.org/manual/nixpkgs/unstable/#sec-stdenv-phases):
> 
> > This generic command (mkDerivation) either invokes a script at buildCommandPath, or a buildCommand, or a number of phases. Package builds are split into phases to make it easier to override specific parts of the build (e.g., unpacking the sources or installing the binaries).

As I didn't know very well what to do, I copied the [komga package](https://github.com/NixOS/nixpkgs/blob/301f4bfbd7c7d5a7cec710f91506c6eda4d32f94/pkgs/servers/komga/default.nix#L22) which seemed really close to me. I'm not sure this is the best option to choose

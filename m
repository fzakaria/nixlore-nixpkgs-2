From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Wed, 17 Jan 2024 21:50:21 +0000
Message-ID: <257733.rc1456525504@nixpkgs.nixlore.dev>
In-Reply-To: <257733.patch.bb52194e8eba@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.patch.bb52194e8eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1456525504
X-GitHub-Login: h7x4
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

Just making sure, was there a good reason for the choice of `buildCommand` over `buildPhase`? This seems to disable all other phases, making overrides with extensions to `patchPhase` or `buildPhase` completely useless without warning.

Quoting the [nixpkgs manual about stdenv phases](https://nixos.org/manual/nixpkgs/unstable/#sec-stdenv-phases):

> This generic command (mkDerivation) either invokes a script at buildCommandPath, or a buildCommand, or a number of phases. Package builds are split into phases to make it easier to override specific parts of the build (e.g., unpacking the sources or installing the binaries).

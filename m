From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.riscof: init 1.25.2
Date: Fri, 03 Feb 2023 13:37:51 +0000
Message-ID: <213832.rc1095808689@nixpkgs.nixlore.dev>
In-Reply-To: <213832.rc1095259528@nixpkgs.nixlore.dev>
References: <213832@nixpkgs.nixlore.dev> <213832.rc1095259528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213832#discussion_r1095808689
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sail/default.nix b/pkgs/development/ocaml-modules/sail/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    dune install --prefix $out --libdir $OCAMLFIND_DESTDIR
> +    runHook postInstall
> +  '';
> +  postInstall = ''
> +    wrapProgram $out/bin/sail --set SAIL_DIR $out/share/sail
> +  '';

The build fails without them, as the default `buildDunePackage` only builds the `[pname]` package, but sail includes multiple packages in one source tree

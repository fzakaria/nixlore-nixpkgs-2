From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Fri, 15 Jan 2021 04:59:45 +0000
Message-ID: <108562.rc557862666@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc553388694@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc553388694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r557862666
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/symbolic/default.nix b/pkgs/development/octave-modules/symbolic/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +}).overrideAttrs (oldAttrs: rec {
> +  dontUnpack = false;
> +  buildPhase = ''
> +      substituteInPlace inst/private/defaultpython.m --replace python3 ${pythonEnv}/bin/python
> +    '';
> +  dontInstall = false;
> +  installPhase = ''
> +      mkdir -p $out

Now, `build-octave-package.nix` has `runHook`s in its `buildPhase` to ensure those are run, although they are not very helpful right now as I don't decompress the tarball, as octave prefers to work with tarballs.

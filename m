From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 20 Jan 2021 21:00:28 +0000
Message-ID: <108562.rc561300234@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r561300234
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/build-octave-package.nix b/pkgs/development/interpreters/octave/build-octave-package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +    # We don't install here, because that's handled when we build the environment
> +    # together with Octave.
> +    dontInstall = true;
> +
> +    inherit meta;
> +  } // { inherit patchPhase; };
> +in lib.extendDerivation true passthru self

I think previously [@FRidh said](https://github.com/NixOS/nixpkgs/pull/108562#discussion_r556626751) that exactly this line - `extendDerivation` was a hack needed for python not needed here. I too think we should get by with just `stdenv.mkDerivation` as always.

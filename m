From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mopidy-ytmusic: 0.3.2 -> 0.3.5
Date: Thu, 17 Feb 2022 02:38:38 +0000
Message-ID: <155508.rc808619872@nixpkgs.nixlore.dev>
In-Reply-To: <155508.patch.c31a61390bb9@nixpkgs.nixlore.dev>
References: <155508@nixpkgs.nixlore.dev> <155508.patch.c31a61390bb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155508#discussion_r808619872
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/ytmusic.nix b/pkgs/applications/audio/mopidy/ytmusic.nix
> @@ -16,7 +16,12 @@ python3Packages.buildPythonApplication rec {
> [...]
> 
> -  doCheck = false;
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace 'ytmusicapi>=0.19.1,<0.20.0' 'ytmusicapi>=0.19.1'
> +  '';
> +
> +  doCheck = true;

Tests are enables automatically for Python packages. However
> Ran 0 tests in 0.000s

because the tests are not shipped on PyPI. We could use `fetchFromGitHub` instead.

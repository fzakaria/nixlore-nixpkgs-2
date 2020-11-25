From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] herbstluftwm 0.8.3 -> 0.9.1 + add tests
Date: Wed, 25 Nov 2020 20:02:02 +0000
Message-ID: <104920.rc530615013@nixpkgs.nixlore.dev>
In-Reply-To: <104920.patch.a6cdb113bd5f@nixpkgs.nixlore.dev>
References: <104920@nixpkgs.nixlore.dev> <104920.patch.a6cdb113bd5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104920#discussion_r530615013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/herbstluftwm/default.nix b/pkgs/applications/window-managers/herbstluftwm/default.nix
> @@ -39,8 +40,29 @@ stdenv.mkDerivation rec {
> [...]
>      patchShebangs doc/gendoc.py
> +    substituteInPlace tests/conftest.py --replace "/usr/bin/env bash" ${runtimeShell}
> +    substituteInPlace tests/test_herbstluftwm.py --replace "/usr/bin/env bash" ${runtimeShell}
> +    substituteInPlace share/autostart --replace /etc/xdg/herbstluftwm $out/etc/xdg/herbstluftwm
> +  '';
> +
> +  checkPhase = ''
> +    python3 -m pytest ../tests

Please use the ``python.interpreter``.

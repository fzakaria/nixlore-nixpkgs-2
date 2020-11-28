From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] herbstluftwm 0.8.3 -> 0.9.1 + add tests
Date: Sat, 28 Nov 2020 14:50:07 +0000
Message-ID: <104920.rc532048206@nixpkgs.nixlore.dev>
In-Reply-To: <104920.rc530615013@nixpkgs.nixlore.dev>
References: <104920@nixpkgs.nixlore.dev> <104920.rc530615013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104920#discussion_r532048206
X-GitHub-Login: ThibautMarty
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

I would need to use `(python3.withPackages (ps: with ps; [ ewmh pytest xlib ])).interpreter` to make it works (or wrap it with a `let … in`). Is that what you want?

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.swspotify: init at 1.2.1, swaglyrics: init at 1.2.2
Date: Wed, 07 Oct 2020 00:28:21 +0000
Message-ID: <96051.rc500669581@nixpkgs.nixlore.dev>
In-Reply-To: <96051.patch.05acbd367214@nixpkgs.nixlore.dev>
References: <96051@nixpkgs.nixlore.dev> <96051.patch.05acbd367214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96051#discussion_r500669581
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swspotify/default.nix b/pkgs/development/python-modules/swspotify/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, lib, buildPythonPackage, fetchFromGitHub, requests, flask-cors, dbus-python, pytestCheckHook, mock }:
> +
> +buildPythonPackage rec {
> +  pname = "SwSpotify";
> +  version = "1.2.1";

```suggestion
  version = "1.2.1";
  disabled = isPy27;
```
```
builder for '/nix/store/4fyyxy5zj2k065yxwqml2vs3l6c1l98w-python2.7-SwSpotify-1.2.1.drv' failed with exit code 4; last 10 log lines:
  tests/test_spotify.py:10: in <module>
      from SwSpotify.spotify import song, artist, get_info_windows, get_info_web
  E     File "/build/source/SwSpotify/spotify.py", line 71
  E       raise SpotifyClosed from None
  E                              ^
  E   SyntaxError: invalid syntax
```

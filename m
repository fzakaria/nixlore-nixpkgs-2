From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: remove unused dependencies
Date: Wed, 29 Jul 2020 20:44:16 +0000
Message-ID: <94108.rc462576975@nixpkgs.nixlore.dev>
In-Reply-To: <94108.patch.7f15e31671e6@nixpkgs.nixlore.dev>
References: <94108@nixpkgs.nixlore.dev> <94108.patch.7f15e31671e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94108#discussion_r462576975
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -1,28 +1,14 @@
> [...]
>  , stdenv
> -, openglSupport ? true
> -, libX11
> -, pyopengl
>  , buildPythonPackage
>  , fetchPypi
>  , pkgconfig
> -, libjpeg

Per discussion above, I do not recommend merging these changes as python packages need to have their runtime dependencies in `buildInputs`, and the developers of wxPython Phoenix indicate that these are dependencies. If it is demonstrated that the tests succeed despite this omission I would be in favor of the change, but am skeptical as is since no tests are running.

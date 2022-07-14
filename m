From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.wrapQtAppsHook: also wrap scripts, pretty error, show hints
Date: Thu, 14 Jul 2022 12:17:38 +0000
Message-ID: <181465.c1184377544@nixpkgs.nixlore.dev>
In-Reply-To: <181465@nixpkgs.nixlore.dev>
References: <181465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181465#issuecomment-1184377544
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> only `nativeBuildInputs` are passed to `qtHostPathHook`
> [the manual](https://gsc.io/70266391-48a6-49be-ab5d-acb5d7f17e76-nixpkgs/doc/nixpkgs-manual/html/ssec-setup-hooks.html) says that also `buildInputs` should be passed ...

this is true only for `python3.pkgs.buildPythonPackage`

in `stdenv.mkDerivation`, the `hostOffset` hook also works with `buildInputs = [ qtbase ]`



> I think the correct fix is to move `qtHostPathHook` from `hostOffset` to `targetOffset`

yes, this works for both `mkDerivation` and `buildPythonPackage` : )

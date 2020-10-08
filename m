From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Thu, 08 Oct 2020 11:36:05 +0000
Message-ID: <99956.c705510914@nixpkgs.nixlore.dev>
In-Reply-To: <99956@nixpkgs.nixlore.dev>
References: <99956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956#issuecomment-705510914
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In any case, If it'll turn out that we can't switch to libsForQt5.callPackage for these packages, I'm afraid we'll wind up with many more ugly qutebrowser like overrides.. Do you think @FRidh we could make that a bit prettier?
> 
> I suppose one could do
> 
> ```nix
> mypackage = (pkgs.extend(final: prev: {
>   qt5 = prev.qt514;
>   libsForQt5 = prev.libsForQt514;
> })).libsForQt5.callPackage ... { };
> ```
> 
> which I think is cleanest. This probably takes more effort to evaluate though and thus probably should be avoided.

What if we'll put a `pyqt5-py3` attribute in every `libsForQt5` attrset? This way, in `all-packages.nix` you could simply `libsForQt514.callPackage` and then in the expression import `pyqt5-py3` directly.

`cadence` for example needs a similar override to `qutebrowser`.

From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] yubioath-flutter: 6.1.0 -> 6.2.0
Date: Fri, 12 May 2023 10:36:14 +0000
Message-ID: <230674.c1545536735@nixpkgs.nixlore.dev>
In-Reply-To: <230674@nixpkgs.nixlore.dev>
References: <230674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230674#issuecomment-1545536735
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ah. `pythonRelaxDepsHook` doesn't seem to work for `pyproject` builds.
> > My advice then is to extend the existing `postPatch` which relaxes dependencies - just adding two new lines following the existing format for `Pillow` (we have 9.4 at the moment, 9.5 is coming in #228493), and for `yubikey-manager` should be enough.
> 
> I am clearly seeing it being used across nixpkgs with pyproject.

Oh, you're right. Looking more closely at the implementation, it's because our pname and version don't match our wheel output - we'd have to set pname to `authenticator-helper` and version to `0.1.0` to make it work, which we could do, but that generates a completely useless output path, and it's probably "nicer" to have it tied more closely to the actual yubioath name/version, rather than having a generic name. But maybe that's outweighed by the utility of just using `pythonRelaxDeps` instead of substituteInPlace.

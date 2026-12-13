From: "lajp" <lajp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqtgraph: fix tests with Qt 6.12.1
Date: Sun, 13 Dec 2026 12:18:03 +0000
Message-ID: <601459.rc4903936793@nixpkgs.nixlore.dev>
In-Reply-To: <601459.rc4903862540@nixpkgs.nixlore.dev>
References: <601459@nixpkgs.nixlore.dev> <601459.rc4903862540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601459#discussion_r4903936793
X-GitHub-Login: lajp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtgraph/default.nix b/pkgs/development/python-modules/pyqtgraph/default.nix
> @@ -38,6 +38,13 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-T5rhaBtcKP/sYjCmYNMYR0BGttkiLhWTfEbZNeAdJJ0=";
>    };
>  
> +  patches = [
> +    # Qt 6.12.1 folds consecutive MoveTo elements when reading a QPainterPath
> +    # from a QDataStream; adjust the test expectation accordingly.
> +    # Remove once a release includes https://github.com/pyqtgraph/pyqtgraph/pull/3642
> +    ./qt-6.12.1-fold-moveto.patch

There's no patch to fetch, is there? The upstream PR does a bunch of other things

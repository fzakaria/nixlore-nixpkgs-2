From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] streamdeck-ui: init at 2.0.4
Date: Sat, 09 Jul 2022 17:28:02 +0000
Message-ID: <177240.rc917290118@nixpkgs.nixlore.dev>
In-Reply-To: <177240.rc917058173@nixpkgs.nixlore.dev>
References: <177240@nixpkgs.nixlore.dev> <177240.rc917058173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177240#discussion_r917290118
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiboken2/default.nix b/pkgs/development/python-modules/shiboken2/default.nix
> @@ -26,6 +26,9 @@ stdenv.mkDerivation {
>    dontWrapQtApps = true;
>  
>    postInstall = ''
> +    cd ../../..
> +    python setup.py egg_info --build-type=shiboken2

no, we prefer to use `${python.interpreter}` so that interpreters like `pypy` can be used. Hard coding `python` pretty much vendor locks you into only using cpython. Which is what you want 99% of the time, but hey, why encode assumptions?

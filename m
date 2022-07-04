From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/85] vscode-extensions.ms-python.python: 2022.0.1814523869 -> 2022.9.11791004
Date: Mon, 04 Jul 2022 16:42:58 +0000
Message-ID: <179530.rc913145649@nixpkgs.nixlore.dev>
In-Reply-To: <179530.rc911988710@nixpkgs.nixlore.dev>
References: <179530@nixpkgs.nixlore.dev> <179530.rc911988710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179530#discussion_r913145649
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cherrypy/default.nix b/pkgs/development/python-modules/cherrypy/default.nix
> @@ -92,7 +92,7 @@ buildPythonPackage rec {
>      json = [ simplejson ];
>      memcached_session = [ python-memcached ];
>      routes_dispatcher = [ routes ];
> -    ssl = [ pyopenssl ];
> +    ssl = lib.optionals (!stdenv.isDarwin || !stdenv.isAarch64) [ pyopenssl ];

I thought we support that. https://github.com/NixOS/nixpkgs/blob/fbaae54932664c8bd6128753d5880e70208b712d/pkgs/development/interpreters/python/default.nix#L215

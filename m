From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/85] vscode-extensions.ms-python.python: 2022.0.1814523869 -> 2022.9.11791004
Date: Fri, 01 Jul 2022 19:13:03 +0000
Message-ID: <179530.rc912201255@nixpkgs.nixlore.dev>
In-Reply-To: <179530.rc911988710@nixpkgs.nixlore.dev>
References: <179530@nixpkgs.nixlore.dev> <179530.rc911988710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179530#discussion_r912201255
X-GitHub-Login: SuperSandro2000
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

Is that a python inbuilt or only required for python 2?

From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cairocffi: 1.5.1 -> 1.6.1
Date: Wed, 09 Aug 2023 19:55:28 +0000
Message-ID: <247249.rc1289128432@nixpkgs.nixlore.dev>
In-Reply-To: <247249.rc1284923183@nixpkgs.nixlore.dev>
References: <247249@nixpkgs.nixlore.dev> <247249.rc1284923183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247249#discussion_r1289128432
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cairocffi/default.nix b/pkgs/development/python-modules/cairocffi/default.nix
> @@ -60,19 +53,19 @@ buildPythonPackage rec {
>      fontDirectories = [ freefont_ttf ];
>    };
>  
> -  propagatedNativeBuildInputs = [ cffi ];
> +  propagatedNativeBuildInputs = [ cffi flit-core ];

Ah yeah, this was silly. Thanks, defining in `nativeBuildInputs` passes the `pythonImportsCheck`.

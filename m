From: "charlieshanley" <charlieshanley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-gnutls: init at 3.1.9
Date: Mon, 20 Sep 2021 18:44:48 +0000
Message-ID: <138707.rc712424512@nixpkgs.nixlore.dev>
In-Reply-To: <138707.rc712400359@nixpkgs.nixlore.dev>
References: <138707@nixpkgs.nixlore.dev> <138707.rc712400359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138707#discussion_r712424512
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-gnutls/default.nix b/pkgs/development/python-modules/python3-gnutls/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ twisted pyopenssl service-identity ];
> +
> +  patches = [ ./libgnutls-path.patch ];
> +  postPatch = ''
> +    sed -i 's|@gnutlslib@|'"${lib.getLib gnutls}/lib"'|g' gnutls/library/__init__.py
> +  '';

Ok, thanks. Changed.

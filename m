From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.trytond: 6.2.6 -> 6.4.0
Date: Sun, 08 May 2022 21:22:04 +0000
Message-ID: <171354.rc867543158@nixpkgs.nixlore.dev>
In-Reply-To: <171354.patch.a2675e7e293f@nixpkgs.nixlore.dev>
References: <171354@nixpkgs.nixlore.dev> <171354.patch.a2675e7e293f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171354#discussion_r867543158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
> @@ -27,7 +41,14 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ zope_interface incremental automat constantly hyperlink pyhamcrest attrs setuptools typing-extensions ];
>  
> -  passthru.extras.tls = [ pyopenssl service-identity idna ];
> +  passthru.extras-require = rec {
> +    tls = [ pyopenssl service-identity idna ];
> +    conch = [ pyasn1 cryptography appdirs bcrypt ];
> +    conch_nacl = conch ++ [ pynacl ];

Going to drop that in my PR because we do not have openssl below 1.1.1b https://github.com/twisted/twisted/blob/trunk/setup.cfg#L88

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.trytond: 6.2.6 -> 6.4.0
Date: Sun, 08 May 2022 21:10:35 +0000
Message-ID: <171354.rc867542115@nixpkgs.nixlore.dev>
In-Reply-To: <171354.patch.a2675e7e293f@nixpkgs.nixlore.dev>
References: <171354@nixpkgs.nixlore.dev> <171354.patch.a2675e7e293f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171354#discussion_r867542115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
> @@ -27,7 +41,14 @@ buildPythonPackage rec {
> [...]
> +  passthru.extras-require = rec {
> +    tls = [ pyopenssl service-identity idna ];
> +    conch = [ pyasn1 cryptography appdirs bcrypt ];
> +    conch_nacl = conch ++ [ pynacl ];
> +    serial = [ pyserial ];
> +    http2 = [ h2 priority ];
> +    contextvars = lib.optionals (pythonOlder "3.7") [ contextvars ];
> +  };

I am currently doing major changes in twisted. This needs to be adjusted after that or I cherry-pick those changes into my PR.

Probably doing the later in #171890.

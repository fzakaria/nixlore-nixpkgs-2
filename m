From: "paweld2" <paweld2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenSSL, enable engine_pkcs11 for opensc and p11.
Date: Thu, 21 Jul 2022 12:43:56 +0000
Message-ID: <182135.c1191438710@nixpkgs.nixlore.dev>
In-Reply-To: <182135@nixpkgs.nixlore.dev>
References: <182135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182135#issuecomment-1191438710
X-GitHub-Login: paweld2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a mistake on the configuration. The path is 

`${pkgs.libp11}/lib/engines/libpkcs11.so `

and not 

`${pkgs.libp11}/lib/engine/libpkcs11.so`

Openssl do not provides any error message when the configuration is invalid.

To make openssl use the configuration, I setup this on the environment:

`export OPENSSL_CONF=/path/to/config`

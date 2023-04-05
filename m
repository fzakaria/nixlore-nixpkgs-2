From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsm-client: use `libxcrypt-legacy`, drop `openssl_1_1`, use `concatLines` in module
Date: Wed, 05 Apr 2023 19:38:26 +0000
Message-ID: <224859.c1498018201@nixpkgs.nixlore.dev>
In-Reply-To: <224859@nixpkgs.nixlore.dev>
References: <224859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224859#issuecomment-1498018201
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The pull request also fixes a mistake I did long ago which lead to the inclusion of `openssl` 1.1 as dependency. Reverting that mistake also facilitates the efforts of #210452 .

AFAICT those are some versions of openssl, so replacing them with our (likely more modern, but ABI compatible) version isn't a bad idea IMO.
However, since this is closed source software and they already ship this version of openssl and `openssl_1_1` will be removed eventually, this is probably the way to go.

Personally, I wouldn't vouch for the security of the libraries bundled with this, but I've already said that it's proprietary, so that's probably a given.

I mean, there's `./opt/tivoli/tsm/client/api/bin64/libcrypto.so.1.0.2` from one of the rpms, which I'd assume is OpenSSL 1.0.2, which went EOL 2019-12-09.

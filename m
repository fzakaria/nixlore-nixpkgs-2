From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: Add Loop Hero dependencies
Date: Mon, 29 Mar 2021 17:51:00 +0000
Message-ID: <117287.c809582280@nixpkgs.nixlore.dev>
In-Reply-To: <117287@nixpkgs.nixlore.dev>
References: <117287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117287#issuecomment-809582280
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for OpenSSL 1.0.2, it's provided by Steam runtime, so Steam games can depend on its existence, however games that were designed to run outside of Steam shouldn't be using it as newest version of Ubuntu doesn't even include a package for OpenSSL 1.0.2, as such, it shouldn't be on native list.

The packages added iff  `nativeOnly` are only added when we are not bundling in the Steam Runtime and in effect rolling our own Steam Runtime. In that case I think OpenSSL 1.0 needs to be in there. However, nativeOnly [is marked as broken anyways](https://github.com/NixOS/nixpkgs/blob/8e71416e5d4306c3800133ca6dc2ad4469480b90/pkgs/games/steam/fhsenv.nix#L304) (not to mention very unsupported by Valve.)

----

Anyways, hopefully this can be reverted 2-3 years down the line when either 1) a new Ubuntu comes out with a new version of OpenSSL or 2) Valve enforces SteamRT 2 sandboxing, either of which would break the game and hopefully cause it to be fixed by the devs.

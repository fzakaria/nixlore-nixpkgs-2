From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: Add Loop Hero dependencies
Date: Tue, 30 Mar 2021 06:00:04 +0000
Message-ID: <117287.c809935000@nixpkgs.nixlore.dev>
In-Reply-To: <117287@nixpkgs.nixlore.dev>
References: <117287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117287#issuecomment-809935000
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The packages added iff `nativeOnly` are only added when we are not bundling in the Steam Runtime and in effect rolling our own Steam Runtime. In that case I think OpenSSL 1.0 needs to be in there. However, nativeOnly [is marked as broken anyways](https://github.com/NixOS/nixpkgs/blob/8e71416e5d4306c3800133ca6dc2ad4469480b90/pkgs/games/steam/fhsenv.nix#L304) (not to mention very unsupported by Valve.)

`nativeOnly` is used for `steam-run-native` which may work better for running games and programs outside of Steam (GOG/Humble/itch.io and so on). Programs outside of Steam shouldn't depend on OpenSSL 1.0.2 as Ubuntu doesn't provide this package anymore, so games depending on it would be broken.

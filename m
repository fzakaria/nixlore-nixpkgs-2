From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotube
Date: Wed, 31 Jan 2024 11:35:13 +0000
Message-ID: <200120.c1918930188@nixpkgs.nixlore.dev>
In-Reply-To: <200120@nixpkgs.nixlore.dev>
References: <200120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200120#issuecomment-1918930188
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, so I was looking at the way upstream packages from source, and it seems like they are injecting obfuscated secrets into the generated library using [Envied](https://pub.dev/packages/envied#obfuscationencryption). Those secrets include some API keys, the spotify client IDs and secrets. These secrets could be reverse-engineered from the binary with some effort, but I don't think the package owner would want that. It's probably not a good idea to include them in nixpkgs itself. So even if we found a working way of building from source, we'd never be able to simply distribute it using nixpkgs, unless we require people to supply their own client info with some thing like `spotube.override { spotifyClient = something; }`

I reached the same conclusion while trying to build a derivation from the source code, I think that in this case using the pre built binaries is the only viable solution

From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pufferpanel: build frontend from source
Date: Fri, 16 Jun 2023 07:07:25 +0000
Message-ID: <234124.c1594211731@nixpkgs.nixlore.dev>
In-Reply-To: <234124@nixpkgs.nixlore.dev>
References: <234124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234124#issuecomment-1594211731
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>if that is not working than we have a special case herre which probably requires some more work.

I think I’ve tracked down the cross-compilation issue to Nodejs build system. Currently `pkgsCross.gnu64.nodejs` fails because `-m64` flag is passed for both host and target toolchain on aarch64-linux.
https://github.com/nodejs/node/blob/57679e1c97a90057d5ca9e1f0d1f3c6255d20200/common.gypi#L416-L435

I can successfully build pkgsCross.gnu64.nodejs_20 (but not 18) with the https://github.com/NixOS/nixpkgs/commit/840141d50498d5d4dba26135ff245e89d87faf29 commit applied. When overriding buildNpmPackage to nodejs_20, pkgsCross.gnu64.pufferpanel successfully builds and runs on target system.

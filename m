From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repackage node2nix generated packages using buildNpmPackage
Date: Tue, 02 May 2023 18:42:41 +0000
Message-ID: <229475.c1531972355@nixpkgs.nixlore.dev>
In-Reply-To: <229475@nixpkgs.nixlore.dev>
References: <229475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229475#issuecomment-1531972355
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gone over a couple of the packages so far, and it seems to be not as straightforward as I initially thought it would be 😛

- @angular/cli and @commitlint/cli use yarn, and do not have a `package-lock.json`
- @antfu/ni and @astrojs/language-server use pnpm, and likewise have no `package-lock.json`
- @nestjs/cli and @squoosh/cli fail due to issue with building `node-gyp`, but those seem to be addressed in #206477, I'll investigate if that PR makes them possible to build

From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma-engines: 3.14.0 -> 3.15.1
Date: Thu, 09 Jun 2022 21:37:31 +0000
Message-ID: <177058.c1151649181@nixpkgs.nixlore.dev>
In-Reply-To: <177058@nixpkgs.nixlore.dev>
References: <177058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177058#issuecomment-1151649181
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the node package it just crashes, even if we set the version statically in the overrides.

On reading [the manual on JS packages](https://nixos.org/manual/nixpkgs/unstable/#javascript-packages-nixpkgs):

*  A JS package (manually packaged in nixpkgs) should only provide end user software packages, such as CLIs. Libraries should only be added to the package set if there is a `non-NPM package` that requires it.

*  When it is desired to use NPM libraries in a development project, use the `node2nix` generator directly on the `package.json` configuration file of the *project*.

Question: May `nodePackages.prisma` package be removed from nixpkgs and downloaded directly by the project npm fetcher instead? (Would it work?)

Just tested on my local project, Prisma being installed by the project npm fetcher (in this case, `npm install`), without `nodePackages.prisma` at `shell.nix`/`default.nix` and *seems* to work.

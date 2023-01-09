From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Authelia
Date: Mon, 09 Jan 2023 14:00:31 +0000
Message-ID: <165345.c1375664926@nixpkgs.nixlore.dev>
In-Reply-To: <165345@nixpkgs.nixlore.dev>
References: <165345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165345#issuecomment-1375664926
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dit7ya, sorry I've been dragging my feet a bit on this PR.

Building the front end from source is very nice. My PR just grabs the frontend from GH releases, this started pre `buildNpmPackage` being merged.

We might be able to add pnpm lockfile support to [fetch-npm-deps](https://github.com/NixOS/nixpkgs/tree/nixos-22.11/pkgs/build-support/node/fetch-npm-deps) at some point :shrug: 

How did you generate the lockfile? The commonly accepted method looks like `pnpm install` then `npm install --only-lock-file` but I think that still leads to differences

https://github.com/pnpm/pnpm/discussions/3367#discussioncomment-2919171

Since the package.json is actually very strict and not using any semver symbols like `^` it might actually remain accurate so we might not have that issue

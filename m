From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildBunModules: init
Date: Sat, 09 Sep 2023 02:11:17 +0000
Message-ID: <221981.r1618546229@nixpkgs.nixlore.dev>
In-Reply-To: <221981@nixpkgs.nixlore.dev>
References: <221981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221981#pullrequestreview-1618546229
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We more or less can't rely on the content of `node_modules` directory itself.

Take a look at how `buildNpmPackage` is implemented -- we implement a custom fetcher that creates a known-deterministic tree of the required dependencies.

I'm not sure how feasible this will be with bun, though, but I'm afraid this can't be merged in its current state.

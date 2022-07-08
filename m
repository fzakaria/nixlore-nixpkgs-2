From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flake: add Nixpkgs default arguments as input
Date: Fri, 08 Jul 2022 09:38:18 +0000
Message-ID: <160061.c1178775386@nixpkgs.nixlore.dev>
In-Reply-To: <160061@nixpkgs.nixlore.dev>
References: <160061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160061#issuecomment-1178775386
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am eagerly waiting for this (or any other similar solution) to be merged.

As mentioned in the PR, it would solve a common problem of flakes, that is to provide packages with unfree licenses. The current status is either to:
1. Provide package outputs that cannot be built (bad)
2. Instantiate our own nixpkgs, without any prompt of the user (bad)

A flake with unfree outputs could just bundle its default nixpkgs config, that allows for `allowUnfree = true`, while also being able to follow the user's config, eliminating problem 2.

--- 
Another usecase that comes to my mind is using `config.contentAddressedByDefault = true`. As a flake writer, I need to use `nixpkgs.legacyPackages` so my consumers can bring their own nixpkgs with their config. Even then, they would have to use an intermediate flake to wrap nixpkgs, such that it would import nixpkgs with its config, then re-export it, and then set the follows.

Consuming flake -> nixpkgs with contentAddressedByDefault -> My flake

In a similar fashion to https://github.com/numtide/nixpkgs-unfree , but for every combination of configuration options...

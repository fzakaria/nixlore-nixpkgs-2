From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xquartz
Date: Thu, 13 Jul 2023 07:18:10 +0000
Message-ID: <243101.c1633699445@nixpkgs.nixlore.dev>
In-Reply-To: <243101@nixpkgs.nixlore.dev>
References: <243101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243101#issuecomment-1633699445
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like fallout related to https://github.com/NixOS/nixpkgs/issues/233265, from which I gather that `mesa` is broken upstream on macOS.

The simavr derivation depends on `libGL` as well as `freeglut` and `libGLU`, which depend on `libGL` (based on mesa). If we can think of a way to build it on macOS without these dependencies, we can update the derivation.

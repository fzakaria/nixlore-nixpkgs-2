From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] ghc: add new version 8.8.4
Date: Fri, 31 Jul 2020 19:04:36 +0000
Message-ID: <93940.c667303583@nixpkgs.nixlore.dev>
In-Reply-To: <93940@nixpkgs.nixlore.dev>
References: <93940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93940#issuecomment-667303583
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [6d54b2f](https://github.com/NixOS/nixpkgs/commit/6d54b2f918cf583ac7d909d6bf5ccd63d5be44b5) ghc 8.8.4, 8.10.1: disable profiled builds on aarch64 to avoid 2GB output limit

Back-porting this commit feels like a good idea. I'm not sure how to test whether the change actually works for aarch64, but Hydra might do that verification for us for free, maybe? I suppose @vcunat might be able to advice.

> * [8ffedd8](https://github.com/NixOS/nixpkgs/commit/8ffedd83693d6effd1c271f3ad17c38f7dcecf42) haskellPackages: bump default compiler to ghc-8.8.4

This commit should NOT be back-ported. Users of a stable release branch probably don't want their default compiler to be updated.

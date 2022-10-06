From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Thu, 06 Oct 2022 22:27:06 +0000
Message-ID: <194207.c1270764517@nixpkgs.nixlore.dev>
In-Reply-To: <194207@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#issuecomment-1270764517
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are technically correct, but what I'm trying to achieve by suggesting this is to clean up the custom merging code, and move the responsibility for merging from two places to one.

The `pkgs/top-level/config.nix` module is more developed than the NixOS one, and it's also used for documentation, so I think it makes sense to use that one.

By representing the merging behavior with the module system, it can be understood more easily without having to dig through the custom code. Code of such complexity needs tests and I don't want to ask you to write tests for an unnecessary solution. And it does have at least two subtle problems because `types.anything` is stricter than it should be, and overlays (called "overrides" here) shouldn't be ordered arbitrarily by the module system.

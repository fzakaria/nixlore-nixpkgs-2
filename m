From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix impurities for Zig compiler and Zig outputs
Date: Tue, 07 Feb 2023 23:42:21 +0000
Message-ID: <214440.c1421655194@nixpkgs.nixlore.dev>
In-Reply-To: <214440@nixpkgs.nixlore.dev>
References: <214440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214440#issuecomment-1421655194
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you reiterate them here (perhaps rephrased from the Nix point of view rather than upstream's)?

I agree zig should default to baseline cpu when used as a dependency in nixpkgs, but zig is also used outside the nix sandbox, and the patch changes the default that could be confusing for users and upstream.

> How are default compiler flags usually set in nixpkgs for other compilers?

I don't know much about the other compilers, but for rust it is abstracted away with `buildRustPackage`, and flags are added with things like `cargoBuildFlags` and `cargoTestFlags`. For zig, since we don't have something like `buildRustPackage`, the easiest solution might be to use setup hooks https://github.com/NixOS/nixpkgs/pull/214440#issuecomment-1416649075.

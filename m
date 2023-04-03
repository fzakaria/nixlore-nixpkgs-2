From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: provide nixpkgs used to build nixos to modules
Date: Mon, 03 Apr 2023 15:08:40 +0000
Message-ID: <224471.r1369245705@nixpkgs.nixlore.dev>
In-Reply-To: <224471@nixpkgs.nixlore.dev>
References: <224471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224471#pullrequestreview-1369245705
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

:-1: on `inputs` because it is anti-modular.

This PR confirms the `inputs` anti-pattern, which is a bad form of global state. You should pass any dependencies in through flake.nix instead. It's not as convenient, but otherwise your modules are not reusable outside the flake, unless the same `inputs` are also present in the consuming flake.

Furthermore, it creates a split where it is unclear whether a module can access these module arguments. I'd be in favor of a module argument that specifies the root of nixpkgs _as a path_ because the bundling of NixOS into Nixpkgs is a fact that has been reconfirmed on many occasions, that it's not going away, and a path does not depend on experimental features, so that anyone can use a NixOS module, regardless of their nix preferences.

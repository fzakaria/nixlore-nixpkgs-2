From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix expose forAllSystems
Date: Mon, 06 Feb 2023 23:02:46 +0000
Message-ID: <208020.c1419905624@nixpkgs.nixlore.dev>
In-Reply-To: <208020@nixpkgs.nixlore.dev>
References: <208020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208020#issuecomment-1419905624
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blueprints are ok, but they're only one solution in a spectrum of ways you can work with dependencies.

 - blueprints: everything injectable; some wiring not reused
 - function from nixpkgs to attribute set of packages: adopt the upstream wiring, but avoid an extra nixpkgs
 - flake packages attribute, and no follows: use the package exactly as tested by upstream, incur the extra nixpkgs

Each of these is a valid way of presenting and consuming packages, but none of them have a finalized design or cli integration
 - blueprints: better to be simplified into modules (drv-parts?)
 - function from nixpkgs to attribute set of packages: a possible generalization of the flake schema
    - suggesting it here https://github.com/NixOS/nix/issues/7709#issuecomment-1415961961
 - even if we don't apply such a generalization, the need for enumeration is a problem, as is the inability to hint/suggest/require follows as needed, and an important potential benefit hasn't been realised yet: inter-flake evaluation cache (as opposed to cli <-> evaluator boundary level cache)

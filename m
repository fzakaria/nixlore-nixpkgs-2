From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flake: add Nixpkgs default arguments as input
Date: Fri, 08 Jul 2022 13:37:29 +0000
Message-ID: <160061.c1178999597@nixpkgs.nixlore.dev>
In-Reply-To: <160061@nixpkgs.nixlore.dev>
References: <160061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160061#issuecomment-1178999597
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So one thing that NixOS teaches us is that function parameters, and by extension the attributes in them (config.*, etc) are suitable for configuration.

I think what we've learned is that functions (at least as done in Nix) are *not* suitable for configuration since they lack discoverability and overridability. The NixOS module system is a lot better from that perspective.

> To understand what Flakes are, we can decompose them into
>
>    a system for retrieving and locking dependencies
>    a set of CLI improvements
>    a dependency injection system

Flakes are intended as the first (specifying/locking repo dependencies). The CLI improvements (and conventions like standard flake outputs) are built on top of it, but are not part of the flake spec. It was not intended as a dependency injection system.

> It's not too late to simplify flakes.

I don't think there is that much that can be simplified further, since the flake spec is already pretty minimal. The only major thing to reconsider is the input override mechanism, since that allows flake inputs to be (ab)used for dependency injection. For the flake standardization RFC, we could keep overrides as an experimental feature for the time being.

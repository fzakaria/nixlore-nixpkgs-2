From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Allow activation scripts to restart units
Date: Thu, 09 Sep 2021 17:30:04 +0000
Message-ID: <137124.c916296521@nixpkgs.nixlore.dev>
In-Reply-To: <137124@nixpkgs.nixlore.dev>
References: <137124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137124#issuecomment-916296521
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae There is no way to hash a file in nix without having the actual file, hence needing it at evaluation time. This breaks use cases like Hydra (which has an evaluator itself) and `nixos-upgrade` since that would need all secrets in order to hash them. Generating nix code with the hashes is silly, hacky and as ugly as the solution I'm currently using.

Also I think discussing the implementation of a secrets provider is kind of out of scope for this PR. This PR just enables restarting units from activation scripts and does not care about what's actually using it. Bikeshedding my example will most likely not not bring this into any relevant direction.

From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: define tailscaled.service in nixos module
Date: Thu, 20 Apr 2023 02:49:27 +0000
Message-ID: <227140.c1515635993@nixpkgs.nixlore.dev>
In-Reply-To: <227140@nixpkgs.nixlore.dev>
References: <227140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227140#issuecomment-1515635993
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to go against the past convention that nixos pushed towards (or at least pushed me towards in my own PRs), which is to not reinvent the upstream service definition (because that creates a maintenance burden on nixos to port every change). I would like some confirmation from more senior NixOS maintainers that this is no longer the convention, and that NixOS does want the maintenance burden of porting+translating config changes.

As a simple example in this change, the handling of extraFlags no longer matches upstream's. It's _probably_ a benign no-op in this case, but the NixOS definition is already starting to deviate from upstream.

If the goal is to allow passing extraFlags, I would add that to the existing Environment override (which already specifies additional flags, in a way compatible with how the upstream unit expects extra arguments).

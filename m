From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rust-motd: allow ordering sections
Date: Thu, 21 Sep 2023 11:16:09 +0000
Message-ID: <256407.c1729362436@nixpkgs.nixlore.dev>
In-Reply-To: <256407@nixpkgs.nixlore.dev>
References: <256407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256407#issuecomment-1729362436
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, in case anybody wants to test this on 23.05, you'll also need https://github.com/Ma27/nixpkgs/commit/058e5fcb2414916eeb1536e2f0864405909801d7 (explanation is in the commit's body).

> Having to pass through jq feels like a bit of a hack but I cannot think of a better way.

Since Nix orders attributes internally and I couldn't find a reasonable way to do this in pure Nix (admittedly I was considering to write my own TOML renderer, but after looking at the spec I decided that this is the simpler approach).

One could also implement a DAG-like type as it's done in home-manager already, but a change to the module-system itself would probably take even more time to be ready (and there's pending prior work already, e.g. https://github.com/NixOS/nixpkgs/pull/97392).

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: strip query from filename
Date: Wed, 30 Dec 2020 21:11:00 +0000
Message-ID: <107515.c752759682@nixpkgs.nixlore.dev>
In-Reply-To: <107515@nixpkgs.nixlore.dev>
References: <107515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107515#issuecomment-752759682
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wrote the related NixOS/rfcs#84, where I intentionally pointed out that all fetchers should use the same `name`, so that the store path can be reused between them. In this case, we also have `nix-prefetch-url` which currently fails with the same error as `pkgs.fetchurl`, `builtins.fetchurl` or `<nix/fetchurl.nix>`. This PR would make `pkgs.fetchurl` not fail where `nix-prefetch-url`, `builtins.fetchurl` and `<nix/fetchurl.nix>` still would.

I think let's first see where the discussion in NixOS/rfcs#84 goes, because depending on that, this PR might not be necessary, or this PR's behavior could also be applied to all other URL fetchers.

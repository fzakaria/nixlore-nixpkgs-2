From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/documentation.nix: Don't use toString on a path
Date: Fri, 28 Oct 2022 16:58:55 +0000
Message-ID: <198294.r1160370060@nixpkgs.nixlore.dev>
In-Reply-To: <198294@nixpkgs.nixlore.dev>
References: <198294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198294#pullrequestreview-1160370060
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> should generally be avoided because it causes an unnecessary copy to the store

but `toString` calls `coerceToString` with `copyToStore = false`? a quick inspection of store contents doesn't look like extra copies happened with the toString version.

tested with a flake build and a non-flake build using the same config, both work fine.

Reviewed-by: pennae <pennae@users.noreply.github.com>

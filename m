From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: added md-to-db reminder
Date: Sun, 07 Nov 2021 12:19:02 +0000
Message-ID: <141820.c962600611@nixpkgs.nixlore.dev>
In-Reply-To: <141820@nixpkgs.nixlore.dev>
References: <141820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141820#issuecomment-962600611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A blocking commit hook is especially annoying when not properly done and failing in rebases. Also starting a nix-shell and then generating the docs takes best case a few seconds and worst case when nix starts to build things on staging a really long time.

Blocking a merge because docs fail to build or are out of sync is annoying especially if the issue is unrelated and not easily fixable even by a commiter.

In my opinion commiters just need to watch out if both files change and we should probably regenerate the docs in the CI that already builds the docs and make that fail if there is a diff but don't make it blocking.

Also I think we should link to the full docs https://nixos.org/manual/nixpkgs/unstable/#chap-contributing to not duplicate instructions and keep a single source of truth.

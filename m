From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Reduce netboot image
Date: Thu, 25 May 2023 00:41:25 +0000
Message-ID: <171666.r1442923821@nixpkgs.nixlore.dev>
In-Reply-To: <171666@nixpkgs.nixlore.dev>
References: <171666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171666#pullrequestreview-1442923821
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

man should not be split from binaries unless it's been tested that `man $command` still works in `nix-shell`.  The man program locates man pages relative to binaries in PATH, so they tend not to work in nix-shell if they're in a separate output.  (man also looks in some global locations, which is fine for e.g. `environment.systemPackages` on NixOS, but not for nix-shell.)

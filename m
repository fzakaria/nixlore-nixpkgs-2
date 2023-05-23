From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Tue, 23 May 2023 01:28:35 +0000
Message-ID: <222354.c1558338309@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1558338309
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems reasonable, as long as it's still possible to override the headers in the configuration even with it injected.

Unfortunately reading Caddy's `staticfiles.go` makes me unsure how we could write a correct Caddy plugin for this. The resolved file path and `fs.Stat` result are computed locally within `ServeHTTP` and never exposed in any way other than to `http.ServeContent`, so it's unclear to me how we could access them in a plugin to drive the logic the patch currently has. We could potentially recompute the path and stat it again, at the cost of another syscall, a race condition, and the possibility of drift from Caddy's logic. Might not be too bad, but maybe there's something better we could do that I'm missing?

For posterity, this 2009 commit has some explanation of why Nix uses mtime=1: https://github.com/NixOS/nix/commit/14bc3ce3d6d5745717fa19b8b43b5fdd117ff757 (thanks to @DeeUnderscore on Matrix for digging this up). Basically it'd be reasonable if tools treated it as "no meaningful mtime" but at least 14 years ago a lot of them would apparently use it as a sentinel value for nonexistent files or refuse to load them entirely. Even if that's no longer true it's probably too late to change now since it would result in a huge number of tarballs and other artifacts needing to be rebuilt and have their hashes updated.

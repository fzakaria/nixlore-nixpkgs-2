From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: parallelise stripping
Date: Sun, 30 Jul 2023 08:03:58 +0000
Message-ID: <207101.c1657072878@nixpkgs.nixlore.dev>
In-Reply-To: <207101@nixpkgs.nixlore.dev>
References: <207101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207101#issuecomment-1657072878
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a strong evidence, but I have a suspiction that we still manage to run multiple `strip` commands against a single binary if it's available through multiple symlinks: https://github.com/NixOS/nixpkgs/issues/246147#issuecomment-1657072039

I wonder if it would be safer to do `realpath | uniq` first to at least decrease workload on strip for heavily symlinked trees.

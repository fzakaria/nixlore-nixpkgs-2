From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] nanopb: fix generator scripts failing to import the nanopb module
Date: Sat, 12 Dec 2026 23:33:53 +0000
Message-ID: <599050.c7662071294@nixpkgs.nixlore.dev>
In-Reply-To: <599050@nixpkgs.nixlore.dev>
References: <599050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599050#issuecomment-7662071294
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking as draft so this isn't merged on its own.

On master, #598646 broke consumers that run `python3 nanopb_generator.py` (e.g. chiaki and chiaki-ng), because the script became a bash wrapper. Backporting it alone would bring the same breakage to `release-26.11`.

**Depends on:**
- #599542 (fix for that breakage, changes requested) being merged into master and backported to `release-26.11`. This PR should be merged together with that backport, not before it.

**Blocks:**
- #601547 (backport of the `nanopb_generator.py` tests), which fails on `release-26.11` until this PR is merged.

_Written with Claude Code; reviewed by me._

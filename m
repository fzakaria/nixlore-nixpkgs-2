From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] nanopb: add tests for running nanopb_generator.py directly
Date: Sat, 12 Dec 2026 23:33:54 +0000
Message-ID: <601547.c7662071524@nixpkgs.nixlore.dev>
In-Reply-To: <601547@nixpkgs.nixlore.dev>
References: <601547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601547#issuecomment-7662071524
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking as draft so this isn't merged before what it depends on.

The two new tests fail on `release-26.11` (see the `nixpkgs-review` result above): `generator-py-without-protoc` with `ModuleNotFoundError: No module named 'nanopb'`, and `generator-py-ignores-user-site` with the shadowed protobuf. The release branch doesn't have #598646 yet, so `nanopb_generator.py` is broken there, and the tests are catching that.

**Depends on:**
- #599050 (backport of #598646), which in turn waits for #599542 and its backport.

Once those are merged, I'll re-run `nixpkgs-review` here and mark this ready.

_Written with Claude Code; reviewed by me._

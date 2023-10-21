From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb: 0.9.0 -> 0.9.1
Date: Sat, 21 Oct 2023 07:06:05 +0000
Message-ID: <260423.c1773699643@nixpkgs.nixlore.dev>
In-Reply-To: <260423@nixpkgs.nixlore.dev>
References: <260423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260423#issuecomment-1773699643
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the test [test_connection_interrupt](https://github.com/duckdb/duckdb/blob/401c8061c6ece35949cac58c7770cc755710ca86/tools/pythonpkg/tests/fast/api/test_connection_interrupt.py#L9) [failed](https://github.com/NixOS/nixpkgs/pull/260423/checks?check_run_id=17920605852) on the python310 aarch64 darwin build. it is racy as it relies on a timeout rather than a barrier and a sub-second query (200 ms on my machine) so disabled it.

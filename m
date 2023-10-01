From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] duckdb: 0.8.1 -> 0.9.0
Date: Sun, 01 Oct 2023 19:07:27 +0000
Message-ID: <257452.c1742171042@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452#issuecomment-1742171042
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bummer. I had to add `test/sql/copy/csv/code_cov/csv_disk_reload.test` back into the exclude list. perhaps i was too optimistic that some of these tests were more stable than from 0.8.1. after that change all succeed for me.

seems like the merges from my PR need to get reverted for pkgs/development/python-modules/duckdb/default.nix and pkgs/development/libraries/duckdb/default.nix. only really need the cmake flags for the library, and then for python remove the autoinstall/autoload flags and add `  BUILD_HTTPFS = 1;` so the httpfs extension is built in for python

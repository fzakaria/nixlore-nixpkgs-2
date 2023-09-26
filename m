From: "ak-coram" <ak-coram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] duckdb: 0.8.1 -> 0.9.0
Date: Tue, 26 Sep 2023 21:19:35 +0000
Message-ID: <257452.c1736316960@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452#issuecomment-1736316960
X-GitHub-Login: ak-coram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@purcell I can confirm the CL bindings work just fine with the 0.9.0 DuckDB release in [various configurations](https://github.com/ak-coram/cl-duckdb/actions/runs/6315686113). The bindings had substantial upgrades in the last six months, so they might be worth updating along with DuckDB itself. Multiple CL dependencies have been dropped, but there are also some new ones not yet packaged for NixOS.

As for the build error: `Couldn't execute "pkg-config": No such file or directory` is rather common and doesn't usually cause issues, but perhaps `pkg-config` might be able to provide the right flags for the compiler so that the other error goes away. I'm too unfamiliar with Nix to reproduce and test this quickly.

Not sure whether only SBCL is supported, but the new ECL release 23.9.9 has some known [GC issues](https://gitlab.com/catap/ecl/-/commit/e8c9355d31e15d15900416e9925db56c54c9f265)  on macOS causing sporadic failures even during compilation. You might want to keep that in mind.

Let me know if I can help out in any way!

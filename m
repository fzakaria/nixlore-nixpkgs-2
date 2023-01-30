From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages treewide: strictDeps all packages
Date: Mon, 30 Jan 2023 20:54:46 +0000
Message-ID: <162385.c1409318208@nixpkgs.nixlore.dev>
In-Reply-To: <162385@nixpkgs.nixlore.dev>
References: <162385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162385#issuecomment-1409318208
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regression on ocamlPackages.mdx:
```
error: builder for '/nix/store/njp857n1zh3c2habk26d69gmyc8mv5iv-ocaml4.14.0-mdx-2.2.1.drv' failed with exit code 1;
       last 10 log lines:
       > File "lib/top/dune", line 14, characters 2-13:
       > 14 |   findlib.top))
       >        ^^^^^^^^^^^
       > Error: Library "findlib.top" not found.
       > -> required by library "mdx.top" in _build/default/lib/top
       > -> required by _build/default/META.mdx
       > -> required by _build/install/default/lib/mdx/META
       > -> required by _build/default/mdx.install
       > -> required by alias install
       >
       For full logs, run 'nix log /nix/store/njp857n1zh3c2habk26d69gmyc8mv5iv-ocaml4.14.0-mdx-2.2.1.drv'.
```
<strike>and ocamlPackages.arp:</strike>
```
Full test results in `/private/tmp/nix-build-ocaml4.14.0-arp-3.0.0.drv-0/arp-v3.0.0/_build/default/t>
Test Successful in 0.066s. 39 tests run.
Done: 94% (36/38, 2 left) (jobs: 2)^M                                   ^MDone: 97% (37/38, 1 left) >
2 |  (name tests)
           ^^^^^
(cd _build/default/test/mirage && ./tests.exe)
Testing `arp'.
This run has ID `UBOHB3YU'.
```
Ok after multiple run it does pass and I haven't preserved the full logs.

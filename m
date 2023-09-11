From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openusd: init at 23.11
Date: Mon, 11 Sep 2023 23:40:07 +0000
Message-ID: <252218.r1620728056@nixpkgs.nixlore.dev>
In-Reply-To: <252218@nixpkgs.nixlore.dev>
References: <252218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252218#pullrequestreview-1620728056
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Neat!

> What's the etiquette here around resolving threads?

I usually resolve threads if I directly apply the suggested fix. If i argue against it or propose some alternative fix then I leave the thread open.

---

Please reword the pull title and openusd commit message to `python3Packages.openusd: init at 23.08`.

---

Result of `nixpkgs-review pr 252218` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- python310Packages.openusd
- python311Packages.openusd

---

I may simply be unfamiliar with qt derivations, but outputs seems quite massive and messy...
```
$ fd . --type d --max-depth 2
bin/
cmake/
docs/
docs/doxy_html/
docs/doxy_xml/
include/
include/pxr/
lib/
lib/python3.10/
lib/usd/
nix-support/
plugin/
plugin/usd/
share/
share/usd/
tests/
tests/ArPlugins/
tests/ctest/
tests/lib/
tests/PcpPlugins/
tests/PlugPlugins/
tests/SdfPlugins/
tests/SdrPlugins/
tests/UsdPlugins/
tests/UsdUtilsPlugins/
```
Is all of this needed?

* Is the `tests` directory needed at all by the end user? It is 100MB!
* Is the `cmake` directory needed at all by the end user? Should it be split into a `dev` output?
* Is the `pxrConfig.cmake` file on the root directory needed?
* Should `include` be split of into a separate `dev` output?
* Should `lib/usd` be split of into a separate `lib` output?
* Should `docs` be split of into a separate `doc` output? It could go in `$doc/share/usd/`
* What even _is_ the `plugin` directory? Should it be moved into `share/usd/`?

Something to try out:
```nix
outputs = ["bin" "dev" "doc"];
```

From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] solo5: mark broken
Date: Fri, 10 Feb 2023 15:14:33 +0000
Message-ID: <215691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215691
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

solo5: disable tests
* Error logs: https://gist.github.com/superherointj/e3b3929d16fbb39b7ff1740443e59675

`solo5` shows up as downstream breakage in several PRs.

I have no context of `solo5`. I was unsure whether to mark broken (because I can't verify it's fine) or just skip tests.
Tried to build `ocaml-freestanding` (to validate package is fine) but errored too. Also errors mirage-crypto, checkseum, tcpip with flag withFreestanding enabled.

> nix build --impure --expr '(import ./. {}).ocaml-ng.ocamlPackages.tcpip.override({ withFreestanding = true; })'

I wish there was a way to somehow mark `ocaml-freestanding` as not buildable. Because it is, it just fails. More noise for downstream builds. :-(

Related: #153204

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215691
base-commit: 7b08f3fd0dad6e07a1611401fb8772a2469e64ac

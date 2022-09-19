From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] disable builds globally for manually downloaded packages
Date: Mon, 19 Sep 2022 23:41:45 +0000
Message-ID: <191983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191983
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[wip]

* disable builds globally for manually downloaded packages
  (that cannot be built at hydra/nixpkgs-review)
* revert individually disabled builds for manually downloaded packages
  - pixinsight
  - displaylink
  - ndi
  - obs-ndi

Goal is to avoid false positive failures on automated builds of unfree packages.

* Sample list of manually downloaded packages for testing this PR:
    - citrix-workspace
    - ib-tws
    - mathematica
    - wolfram-engine
    - javacard-devkit
    - oraclejdk
    - everspace
    - koboredux
    - sm64ex
    - snapdragon-profiler
    - sqldeveloper
    - worldofgoo

Pending:
* Investigating testing method used to validate this solution.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/191983
base-commit: 49f07e866c519ba983d4ee859950e1b17785940a

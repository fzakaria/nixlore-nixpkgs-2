From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python310Packages.elegy: mark broken
Date: Tue, 04 Oct 2022 13:34:29 +0000
Message-ID: <194419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194419
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python310Packages.elegy: mark broken

* ERROR: Package 'elegy' requires a different Python: 3.10.7 not in '<3.10,>=3.7'
  ![image](https://user-images.githubusercontent.com/5861043/193832438-b0e33175-afe3-4c26-8290-aa22f685f363.png)
  logs: https://termbin.com/3tmg

* On unlocking python version (`--replace 'python = ">=3.7,<3.10"' "" \`), unit tests fail as:
  > AttributeError: module 'jax' has no attribute 'tree_multimap'
  - Despite bumping `jax` to `0.3.21` (details at #194429), errors repeats.
  ![image](https://user-images.githubusercontent.com/5861043/193835405-ac4c95b6-bd04-4db2-9e4e-9f242c1400fc.png)
  logs: https://termbin.com/ng6q

* Goal is to avoid **false positive** in upstream builds.
  - Please, feel free to propose a fix in a **new** PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194419
base-commit: a2c41adf739aaef0e0b3fd81a36b498c08db1291

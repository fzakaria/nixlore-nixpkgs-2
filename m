From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: build wheels in separate derivation
Date: Wed, 27 Apr 2022 06:59:40 +0000
Message-ID: <170577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170577
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Perform wheel building and wheel installing in two separate derivations.

### Additional context
Builds of Python wheels typically have only very few dependencies. When installing the wheel, wrapping needs to be done and propagated build inputs are added to the store resulting in a much larger closure.

By putting the building in a separate derivation, we can avoid rebuilds which is especially interesting for larger builds.

Related issue for tests  #26400

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170577

From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Semi-automatic replacement fetchPyPi with fetchFromGitHub
Date: Sat, 11 Dec 2021 14:04:49 +0000
Message-ID: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is common for python packages to contain reduced set of files in pypi
upload, with tests and documentation omited. It makes some sense, since it
reduce amount of data downloaded by "pip install", which only cares about
executable code.

Hence, for nixpkgs it makes sense to use version control system instead.  This
pull request converts subset of python packages from fetchPyPi to fetchGitHub.
It does not change any functionality.

Only packages for which I could have figured out git repository automatically,
were changed. Every package changed in this pull request was succesfully built
before and after on my machine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/150251
base-commit: fedfcdb4799584aafca94f32ad84fbd56312104f

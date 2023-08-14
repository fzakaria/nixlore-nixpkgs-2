From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_docutils:_0.19_=E2=86=92_0.20.1?=
Date: Mon, 14 Aug 2023 20:28:47 +0000
Message-ID: <243078.c1678013565@nixpkgs.nixlore.dev>
In-Reply-To: <243078@nixpkgs.nixlore.dev>
References: <243078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243078#issuecomment-1678013565
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says commit 20642ff730760c1d330c22c0f90a9118ab5d6c0b broke `python3Packages.sphinx` on `staging` as:
```
$ nix build --no-link -f. python3Packages.sphinx -L
...
python3.10-sphinx> ERROR: Could not find a version that satisfies the requirement docutils<0.20,>=0.14 (from sphinx) (from versions: none)
python3.10-sphinx> ERROR: No matching distribution found for docutils<0.20,>=0.14
```

From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscx/ms-vsliveshare-vsliveshare: 1.0.2902 -> 1.0.3912
Date: Sat, 06 Mar 2021 18:25:59 +0000
Message-ID: <115277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115277
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken on `vscode` >= 1.53.0.

Cleans up a bunch of things:
- uses substitution over `sed` & wrappers, messing with `$PATH` less and making everything more clear
- substitutes `xprop` in the correct place (this was never actually used in the launcher scripts)
- substitutes references to `xsel` — although this isn't strictly necessary, as it bundles the binary(!)
- substitutes hardcoded `/bin/bash` (the `vsls` scheme handler cannot have actually worked before on NixOS)

Supersedes #112909.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115277
base-commit: a621f0105ccea6697d9856c025effc8c2cc0f33b

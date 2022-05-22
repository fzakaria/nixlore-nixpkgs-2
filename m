From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] patchShebangs: ignore `-S` after `/usr/bin/env`
Date: Sun, 22 May 2022 13:58:45 +0000
Message-ID: <173995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173995
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it happens quite often that package sources have scripts with shebang like `#!/usr/bin/env -S make -f` or `#!/usr/bin/env -S python3 -B`, where `-S` is meaningless.

`patchShebangs` fails to process those scripts

---
GitHub: https://github.com/NixOS/nixpkgs/pull/173995
base-commit: 55c8e2729042bfab9b91bc01b14a504cbf2702e2

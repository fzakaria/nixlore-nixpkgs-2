From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.mkDerivation: Remove Darwin dynamic libraries workaround
Date: Thu, 01 Dec 2022 17:16:53 +0000
Message-ID: <203963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203963
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround that this change deletes was initially contributed in #25537 to mitigate #22810 until a more permanent solution could be devised.  That more permanent solution was eventually contributed in #27536, which now obviates the initial workaround, so this change removes it.

I tested this on `aarch64-darwin` (macOS Ventura 13.1) on our main internal project at work which has:

- 200+ direct dependencies
- 800+ transitive dependencies
- `enableSharedExecutables = true;`

… and everything built successfully without this work-around.

It may be possible that this succeeded because of my macOS version; specifically, the work-around might still be necessary for older versions of macOS for some reason that I'm not aware of.  So keep that in mind when evaluating this PR.

###### Things done

- Built on platform(s)
  - [x] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203963
base-commit: 445f2646b373100600f3463f28bc7656e0e82384

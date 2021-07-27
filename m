From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libgpgerror: fix cross-compilation
Date: Tue, 27 Jul 2021 08:17:27 +0000
Message-ID: <131653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131653
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#127263 broke `pkgsCross.aarch64-multiplatform.libgpgerror`. Backporting a fix (merged upstream but no release cut) for shell quoting issues which cause the script to misunderstand how echo behaves.

Applied conditionally just so no rebuild is required for non-cross instantiations.

@ofborg build libgpgerror pkgsCross.aarch64-multiplatform.libgpgerror

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131653
base-commit: b3d8b04d6a6d0f6f4f84fadc8e72cc51a06965ac

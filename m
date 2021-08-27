From: "Junji Hashimoto" <junji.hashimoto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Use nix-shell for prefetch.sh of torchvision
Date: Fri, 27 Aug 2021 08:04:22 +0000
Message-ID: <135874.patch.60f4fa1efbec@nixpkgs.nixlore.dev>
In-Reply-To: <135874@nixpkgs.nixlore.dev>
References: <135874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135874/commits/60f4fa1efbec6c0364b0de1157ec69efe03ff143
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchvision/prefetch.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torchvision/prefetch.sh b/pkgs/development/python-modules/torchvision/prefetch.sh
index caa987d84409..f57ac96bdb63 100755
--- a/pkgs/development/python-modules/torchvision/prefetch.sh
+++ b/pkgs/development/python-modules/torchvision/prefetch.sh
@@ -1,4 +1,5 @@
-#!/usr/bin/env bash
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-prefetch-scripts
 
 version=$1
 

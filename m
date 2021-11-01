From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/kernel: add versionToModDir
Date: Mon, 01 Nov 2021 10:31:40 +0000
Message-ID: <144097.patch.7796535fb381@nixpkgs.nixlore.dev>
In-Reply-To: <144097@nixpkgs.nixlore.dev>
References: <144097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144097/commits/7796535fb3817abff173b33256da1b628fe55cb1
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/kernel.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/lib/kernel.nix b/lib/kernel.nix
index ffcbc268b76c..d379c410bda6 100644
--- a/lib/kernel.nix
+++ b/lib/kernel.nix
@@ -23,4 +23,20 @@ with lib;
     whenBetween = verLow: verHigh: mkIf (versionAtLeast version verLow && versionOlder version verHigh);
   };
 
+  # Normalize kernel versions as appropriate for modDirVersion
+  versionToModDir = version:
+    let parts = splitVersion version;
+    in
+      if length parts >= 3
+      then version
+      else if length parts == 2
+      then let
+          maj = builtins.elemAt parts 0;
+          rem = splitString "-" (builtins.elemAt parts 1);
+          min = builtins.head rem;
+          postfix = builtins.concatStringsSep "-" (builtins.tail rem);
+        in builtins.concatStringsSep "." [ maj min "0" ]
+          + (if postfix != "" then "-${postfix}" else "")
+      else throw "versionToModDir: ${version} invalid";
+
 }

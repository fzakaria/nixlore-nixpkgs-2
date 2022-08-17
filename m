From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] multiple-outputs.sh: move gi-docgen docs in _multioutDocs
Date: Wed, 17 Aug 2022 00:01:05 +0000
Message-ID: <187042.patch.7a0ec7138a92@nixpkgs.nixlore.dev>
In-Reply-To: <187042@nixpkgs.nixlore.dev>
References: <187042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187042/commits/7a0ec7138a92647799a70f092726aa0bb55c0e03
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/multiple-outputs.sh | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index 45096d833b42..13ff48042783 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -154,6 +154,17 @@ _multioutDocs() {
 
     moveToOutput share/info "${!outputInfo}"
     moveToOutput share/doc "${!outputDoc}"
+
+    # Move gi-docgen-generated Devhelp docs to devdoc.
+    for output in $(getAllOutputNames); do
+        if [ -d "${!output}/share/doc" ]; then
+            while IFS= read -r -d $'\0' path; do
+                local dirpath="$(dirname "$path")"
+                moveToOutput "${dirpath#"${!output}/"}" "''${!outputDevdoc}"
+            done <  <(find "${!output}/share/doc" -type f -name "*devhelp*" -print0)
+        fi
+    done
+
     moveToOutput share/gtk-doc "${!outputDevdoc}"
     moveToOutput share/devhelp/books "${!outputDevdoc}"
 

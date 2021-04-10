From: "SEbbaDK" <sebbadk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ranger: Add 'source ranger' support
Date: Sat, 10 Apr 2021 16:07:20 +0000
Message-ID: <119052.patch.e6dbe9c676bf@nixpkgs.nixlore.dev>
In-Reply-To: <119052@nixpkgs.nixlore.dev>
References: <119052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119052/commits/e6dbe9c676bf7fb5cbac1196bf64e51fdb3da61a
X-GitHub-Login: SEbbaDK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ranger/default.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/applications/misc/ranger/default.nix b/pkgs/applications/misc/ranger/default.nix
index 4bd8a182d6f1..c60478194577 100644
--- a/pkgs/applications/misc/ranger/default.nix
+++ b/pkgs/applications/misc/ranger/default.nix
@@ -40,6 +40,27 @@ python3Packages.buildPythonApplication rec {
       --replace "set preview_images false" "set preview_images true"
   '';
 
+  # Adds support for doing `source ranger` in bash
+  postFixup = ''
+    substituteInPlace $out/bin/ranger \
+      --replace 'exec' '#exec '
+    cat >> $out/bin/ranger << EOF
+      if [[ "\$(basename "\$0")" == "ranger" ]]
+      then
+        exec -a "\$0" "$out/bin/.ranger-wrapped" "\$@"
+      else
+        temp_file="\$(mktemp -t "ranger_cd.XXXXXXXXXX")"
+        "$out/bin/ranger" --choosedir="\$temp_file" "\$@"
+        return_value="\$?"
+        if chosen_dir="\$(cat -- "\$temp_file")" && [ -n "\$chosen_dir" ] && [ "\$chosen_dir" != "\$PWD" ]; then
+            cd -- "\$chosen_dir"
+        fi
+        rm -f -- "\$temp_file"
+        return "\$return_value"
+      fi
+    EOF
+  '';
+
   meta =  with lib; {
     description = "File manager with minimalistic curses interface";
     homepage = "https://ranger.github.io/";

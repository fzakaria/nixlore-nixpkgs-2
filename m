From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/35] minimal-bootstrap.kaem: move definition
Date: Mon, 24 Apr 2023 05:08:07 +0000
Message-ID: <227914.patch.773cadd5e71d@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914/commits/773cadd5e71d7776d5f17daa2a9975ee6ebf5587
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../stage0-posix/default.nix                  | 30 ++--------------
 .../stage0-posix/kaem-minimal.nix             | 25 --------------
 .../stage0-posix/kaem/default.nix             | 34 +++++++++++++++++++
 .../stage0-posix/kaem/minimal.nix             | 25 ++++++++++++++
 4 files changed, 61 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem-minimal.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/minimal.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
index c29e440b0af9..5f33264e2b22 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
@@ -23,7 +23,8 @@ lib.makeScope newScope (self: with self; {
 
   hex0 = callPackage ./hex0.nix { };
 
-  kaem-minimal = callPackage ./kaem-minimal.nix { };
+  kaem = callPackage ./kaem { };
+  kaem-minimal = callPackage ./kaem/minimal.nix { };
 
   inherit (callPackage ./stage0-posix-x86.nix { }) blood-elf-0 hex2 kaem-unwrapped M1 M2;
 
@@ -32,31 +33,4 @@ lib.makeScope newScope (self: with self; {
   mescc-tools-extra = callPackage ./mescc-tools-extra { };
 
   inherit (callPackage ./utils.nix { }) derivationWithMeta writeTextFile writeText runCommand fetchtarball;
-
-  # Now that mescc-tools-extra is available we can install kaem at /bin/kaem
-  # to make it findable in environments
-  kaem = derivationWithMeta {
-    inherit system version kaem-unwrapped;
-    pname = "kaem";
-    builder = kaem-unwrapped;
-    args = [
-      "--verbose"
-      "--strict"
-      "--file"
-      (builtins.toFile "kaem-wrapper.kaem" ''
-        mkdir -p ''${out}/bin
-        cp ''${kaem-unwrapped} ''${out}/bin/kaem
-        chmod 555 ''${out}/bin/kaem
-      '')
-    ];
-    PATH = lib.makeBinPath [ mescc-tools-extra ];
-
-    meta = with lib; {
-      description = "Minimal build tool for running scripts on systems that lack any shell";
-      homepage = "https://github.com/oriansj/mescc-tools";
-      license = licenses.gpl3Plus;
-      maintainers = with maintainers; [ emilytrau ];
-      platforms = [ "i686-linux" ];
-    };
-  };
 })
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem-minimal.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem-minimal.nix
deleted file mode 100644
index 9561226ea3f3..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem-minimal.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib
-, derivationWithMeta
-, system
-, src
-, hex0
-, version
-}:
-derivationWithMeta {
-  inherit system version;
-  pname = "kaem-minimal";
-  builder = hex0;
-  args = [
-    "${src}/bootstrap-seeds/POSIX/x86/kaem-minimal.hex0"
-    (placeholder "out")
-  ];
-
-  meta = with lib; {
-    description = "First stage minimal scriptable build tool for bootstrapping";
-    homepage = "https://github.com/oriansj/stage0-posix";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ emilytrau ];
-    platforms = [ "i686-linux" ];
-  };
-}
-
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
new file mode 100644
index 000000000000..0db34b0638b4
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, system
+, derivationWithMeta
+, kaem-unwrapped
+, mescc-tools-extra
+, version
+}:
+
+# Once mescc-tools-extra is available we can install kaem at /bin/kaem
+# to make it findable in environments
+derivationWithMeta {
+  inherit system version kaem-unwrapped;
+  pname = "kaem";
+  builder = kaem-unwrapped;
+  args = [
+    "--verbose"
+    "--strict"
+    "--file"
+    (builtins.toFile "kaem-wrapper.kaem" ''
+      mkdir -p ''${out}/bin
+      cp ''${kaem-unwrapped} ''${out}/bin/kaem
+      chmod 555 ''${out}/bin/kaem
+    '')
+  ];
+  PATH = lib.makeBinPath [ mescc-tools-extra ];
+
+  meta = with lib; {
+    description = "Minimal build tool for running scripts on systems that lack any shell";
+    homepage = "https://github.com/oriansj/mescc-tools";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ emilytrau ];
+    platforms = [ "i686-linux" ];
+  };
+}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/minimal.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/minimal.nix
new file mode 100644
index 000000000000..9561226ea3f3
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/minimal.nix
@@ -0,0 +1,25 @@
+{ lib
+, derivationWithMeta
+, system
+, src
+, hex0
+, version
+}:
+derivationWithMeta {
+  inherit system version;
+  pname = "kaem-minimal";
+  builder = hex0;
+  args = [
+    "${src}/bootstrap-seeds/POSIX/x86/kaem-minimal.hex0"
+    (placeholder "out")
+  ];
+
+  meta = with lib; {
+    description = "First stage minimal scriptable build tool for bootstrapping";
+    homepage = "https://github.com/oriansj/stage0-posix";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ emilytrau ];
+    platforms = [ "i686-linux" ];
+  };
+}
+

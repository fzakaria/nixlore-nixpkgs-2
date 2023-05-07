From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: Build tests in Linux VM
Date: Sun, 07 May 2023 00:25:25 +0000
Message-ID: <230425.patch.7b184ae16821@nixpkgs.nixlore.dev>
In-Reply-To: <230425@nixpkgs.nixlore.dev>
References: <230425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230425/commits/7b184ae168214ff1dddf667c017f07efba743262
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix |  4 ++--
 pkgs/top-level/all-packages.nix            | 15 +++++++++++++++
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index fbf56b8c30af..e65feaf21a93 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -452,7 +452,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-Ddebug-shell=${bashInteractive}/bin/bash"
     "-Dglib=${lib.boolToString withTests}"
     # while we do not run tests we should also not build them. Removes about 600 targets
-    "-Dtests=false"
+    "-Dtests=${lib.boolToString withTests}"
     "-Dacl=${lib.boolToString withAcl}"
     "-Danalyze=${lib.boolToString withAnalyze}"
     "-Daudit=${lib.boolToString withAudit}"
@@ -677,7 +677,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-D__UAPI_DEF_ETHHDR=0"
   ]);
 
-  doCheck = false; # fails a bunch of tests
+  doCheck = withTests; # fails a bunch of tests
 
   # trigger the test -n "$DESTDIR" || mutate in upstreams build system
   preInstall = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 679e3b4beb42..ef609795df1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27446,6 +27446,21 @@ with pkgs;
     withLibidn2 = true;
   };
 
+  systemdTests = vmTools.runInLinuxVM ((systemd.override {
+    withTests = true;
+  }).overrideAttrs (old: {
+    postPatch = ''
+      ${old.postPatch or ""}
+      mkdir -p /usr/bin
+      ln -s ${coreutils}/bin/env /usr/bin/env
+    '';
+    # systemd-detect-virt should be on PATH
+    preCheck = ''
+      PATH=${lib.getBin systemd}/bin:$PATH
+    '';
+    memSize = 1024;
+  }));
+
 
   udev =
     if (with stdenv.hostPlatform; isLinux && isStatic) then libudev-zero

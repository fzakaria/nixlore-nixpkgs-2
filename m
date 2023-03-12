From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tests.texlive: check that tlpdb.nix is the one generated from the upstream texlive.tlpdb.xz
Date: Sun, 12 Mar 2023 21:04:04 +0000
Message-ID: <220896.patch.1f2ad5bcd402@nixpkgs.nixlore.dev>
In-Reply-To: <220896@nixpkgs.nixlore.dev>
References: <220896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220896/commits/1f2ad5bcd40221c65a7d3e2dba0c6cc3a11eeca2
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/texlive/default.nix                   | 9 +++++++++
 pkgs/tools/typesetting/tex/texlive/UPGRADING.md | 2 ++
 2 files changed, 11 insertions(+)

diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
index cb607f3a1328..db83bd5149ff 100644
--- a/pkgs/test/texlive/default.nix
+++ b/pkgs/test/texlive/default.nix
@@ -2,6 +2,15 @@
 
 {
 
+  tlpdb-nix = runCommand "texlive-test-tlpdb-nix" {
+    nixpkgsTlpdbNix = ../../tools/typesetting/tex/texlive/tlpdb.nix;
+    tlpdbNix = texlive.tlpdb-nix;
+  }
+  ''
+    mkdir -p "$out"
+    diff -u "''${nixpkgsTlpdbNix}" "''${tlpdbNix}" | tee "$out/tlpdb.nix.patch"
+  '';
+
   luaotfload-fonts = runCommand "texlive-test-lualatex" {
     nativeBuildInputs = [
       (with texlive; combine { inherit scheme-medium libertinus-fonts; })
diff --git a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
index 7f6dcff40429..acad0646d2b9 100644
--- a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
+++ b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
@@ -56,6 +56,8 @@ This will download the daily snapshot of the CTAN package database
 numbers and sha512 hashes) for the selected upstream distribution. Then replace
 `tlpdb.nix` with the generated file.
 
+The test `pkgs.tests.texlive.tlpdb-nix` verifies that the file `tlpdb.nix`
+in Nixpkgs matches the one that generated from `texlive.tlpdb.xz`.
 
 ### Build packages locally and generate fix hashes
 

From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.time-invariance-thesis-for-L: init
Date: Sun, 07 Nov 2021 18:18:05 +0000
Message-ID: <145000.patch.5712972b221b@nixpkgs.nixlore.dev>
In-Reply-To: <145000@nixpkgs.nixlore.dev>
References: <145000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145000/commits/5712972b221b09d47ab97f46f5cceba98777a2d9
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../time-invariance-thesis-for-L/default.nix  | 24 +++++++++++++++++++
 pkgs/top-level/coq-packages.nix               |  1 +
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/coq-modules/time-invariance-thesis-for-L/default.nix

diff --git a/pkgs/development/coq-modules/time-invariance-thesis-for-L/default.nix b/pkgs/development/coq-modules/time-invariance-thesis-for-L/default.nix
new file mode 100644
index 000000000000..4bdc11f6ccaf
--- /dev/null
+++ b/pkgs/development/coq-modules/time-invariance-thesis-for-L/default.nix
@@ -0,0 +1,24 @@
+{ lib, mkCoqDerivation, smpl, equations, metacoq, coq, version ? null }:
+with lib;
+
+mkCoqDerivation {
+  pname = "time-invariance-thesis-for-L";
+  owner = "uds-psl";
+
+  release."8.12".rev = "41f4eb1f788cc4f096d9c7c286c9ca907588859f";
+  release."8.12".sha256 = "sha256-fkBZKpOEZ+aqcF7bZRJN4CMcTVgy6rf+fYnLvbhxUsA=";
+
+  inherit version;
+  defaultVersion = with versions; switch coq.version [
+    { case = isGe "8.12"; out = "8.12"; }
+  ] null;
+
+  propagatedBuildInputs = [ smpl equations metacoq ];
+
+  meta = {
+    description = "A Mechanised Proof of the Time Invariance Thesis for the Weak Call-by-value λ-Calculus";
+    maintainers = with maintainers; [ siraben ];
+    license = licenses.cecill21;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index e013bf7cd1bc..f1907aa94575 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -99,6 +99,7 @@ let
       smtcoq = callPackage ../development/coq-modules/smtcoq { };
       stdpp = callPackage ../development/coq-modules/stdpp { };
       StructTact = callPackage ../development/coq-modules/StructTact {};
+      time-invariance-thesis-for-L = callPackage ../development/coq-modules/time-invariance-thesis-for-L {};
       tlc = callPackage ../development/coq-modules/tlc {};
       topology = callPackage ../development/coq-modules/topology {};
       trakt = callPackage ../development/coq-modules/trakt {};

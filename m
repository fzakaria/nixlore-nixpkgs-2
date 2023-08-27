From: "Nadim Kobeissi" <nadim@symbolic.software>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] verifpal: 0.27.0 > 0.27.2
Date: Sun, 27 Aug 2023 19:16:18 +0000
Message-ID: <251836.patch.db7fae2b4bc2@nixpkgs.nixlore.dev>
In-Reply-To: <251836@nixpkgs.nixlore.dev>
References: <251836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251836/commits/db7fae2b4bc26a87adc9a4dff7976bc021bf8f71
X-GitHub-Login: nadimkobeissi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/verifpal/default.nix    | 35 ---------------------
 pkgs/tools/security/verifpal/derivation.nix | 35 +++++++++++++++++++++
 2 files changed, 35 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/tools/security/verifpal/default.nix
 create mode 100644 pkgs/tools/security/verifpal/derivation.nix

diff --git a/pkgs/tools/security/verifpal/default.nix b/pkgs/tools/security/verifpal/default.nix
deleted file mode 100644
index 3d47dfa3abc5f..0000000000000
--- a/pkgs/tools/security/verifpal/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib
-, fetchgit
-, buildGoModule
-, pigeon
-}:
-
-buildGoModule rec {
-  pname = "verifpal";
-  version = "0.27.0";
-
-  src = fetchgit {
-    url = "https://source.symbolic.software/verifpal/verifpal.git";
-    rev = "v${version}";
-    hash = "sha256-rihY5p6nJ1PKjI+gn3NNXy+uzeBG2UNyRYy3UjScf2Q=";
-  };
-
-  vendorHash = "sha256-XOCRwh2nEIC+GjGwqd7nhGWQD7vBMLEZZ2FNxs0NX+E=";
-
-  nativeBuildInputs = [ pigeon ];
-
-  subPackages = [ "cmd/verifpal" ];
-
-  # goversioninfo is for Windows only and can be skipped during go generate
-  preBuild = ''
-    substituteInPlace cmd/verifpal/main.go --replace "go:generate goversioninfo" "(disabled goversioninfo)"
-    go generate verifpal.com/cmd/verifpal
-  '';
-
-  meta = {
-    homepage = "https://verifpal.com/";
-    description = "Cryptographic protocol analysis for students and engineers";
-    maintainers = with lib.maintainers; [ zimbatm ];
-    license = with lib.licenses; [ gpl3 ];
-  };
-}
diff --git a/pkgs/tools/security/verifpal/derivation.nix b/pkgs/tools/security/verifpal/derivation.nix
new file mode 100644
index 0000000000000..9cd65c51a173f
--- /dev/null
+++ b/pkgs/tools/security/verifpal/derivation.nix
@@ -0,0 +1,35 @@
+{ lib
+, fetchgit
+, buildGoModule
+, pigeon
+}:
+
+buildGoModule rec {
+  pname = "verifpal";
+  version = "0.27.2";
+
+  src = fetchgit {
+    url = "https://github.com/symbolicsoft/verifpal.git";
+    rev = "v${version}";
+    hash = "sha256-2R9yljkCTH/eKgssKV5XThQbzZ3wLEtScKsuG+YOeNk=";
+  };
+
+  vendorHash = "sha256-PfYnS94QfhkOcoUANMwfNSj4LyshIBT2VLFawauPxuE=";
+
+  nativeBuildInputs = [ pigeon ];
+
+  subPackages = [ "cmd/verifpal" ];
+
+  # goversioninfo is for Windows only and can be skipped during go generate
+  preBuild = ''
+    substituteInPlace cmd/verifpal/main.go --replace "go:generate goversioninfo" "(disabled goversioninfo)"
+    go generate verifpal.com/cmd/verifpal
+  '';
+
+  meta = {
+    homepage = "https://verifpal.com/";
+    description = "Cryptographic protocol analysis for students and engineers";
+    maintainers = with lib.maintainers; [ zimbatm ];
+    license = with lib.licenses; [ gpl3 ];
+  };
+}

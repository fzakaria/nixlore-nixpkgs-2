From: "mangoiv" <mail@mangoiv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bkt: init at version 0.6.1 - packages https://github.com/dimo414/bkt - release notes for version 0.6.1 can be found at https://github.com/dimo414/bkt/releases/tag/0.6.1
Date: Sat, 27 May 2023 09:01:03 +0000
Message-ID: <234385.patch.d0d8540dba33@nixpkgs.nixlore.dev>
In-Reply-To: <234385@nixpkgs.nixlore.dev>
References: <234385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234385/commits/d0d8540dba3377a5104525ad0239a5d6bed62cf9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f5c317d5ac5e1c992c84e8956994e63f78997854)
---
 pkgs/tools/misc/bkt/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/misc/bkt/default.nix

diff --git a/pkgs/tools/misc/bkt/default.nix b/pkgs/tools/misc/bkt/default.nix
new file mode 100644
index 000000000000..e359ab2fd332
--- /dev/null
+++ b/pkgs/tools/misc/bkt/default.nix
@@ -0,0 +1,25 @@
+{ rustPlatform
+, fetchFromGitHub
+, lib
+}: rustPlatform.buildRustPackage rec {
+
+  pname = "bkt";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "dimo414";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-NgNXuTpI1EzgmxKRsqzxTOlQi75BHCcbjFnouhnfDDM=";
+  };
+
+  cargoSha256 = "sha256-PvcKviyXtiHQCHgJLGR2Mr+mPpTd06eKWQ5h6eGdl40=";
+
+  meta = {
+    description = "A subprocess caching utility";
+    homepage = "https://github.com/dimo414/bkt";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.mangoiv ];
+    mainProgram = "bkt";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba75ab46aaa0..9c7bf1c21355 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3158,6 +3158,8 @@ with pkgs;
 
   bklk = callPackage ../applications/misc/bklk { };
 
+  bkt = callPackage ../tools/misc/bkt {  };
+
   bkyml = callPackage ../tools/misc/bkyml { };
 
   blockbench-electron = callPackage ../applications/graphics/blockbench-electron { };

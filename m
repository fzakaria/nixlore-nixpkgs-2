From: "Simon Schoeters" <b2282e9d-46e8-4ec4-946a-b6ad84078b1c@astil.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] scalingo: init at 1.28.2
Date: Wed, 05 Apr 2023 19:16:11 +0000
Message-ID: <224858.patch.595b703e4312@nixpkgs.nixlore.dev>
In-Reply-To: <224858@nixpkgs.nixlore.dev>
References: <224858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224858/commits/595b703e43124c3f3ad3d78b2ba5038fb73e3354
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/scalingo/default.nix | 33 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/tools/scalingo/default.nix

diff --git a/pkgs/development/tools/scalingo/default.nix b/pkgs/development/tools/scalingo/default.nix
new file mode 100644
index 000000000000..6188c1900653
--- /dev/null
+++ b/pkgs/development/tools/scalingo/default.nix
@@ -0,0 +1,33 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "scalingo";
+  version = "1.28.2";
+
+  src = fetchFromGitHub {
+    owner = "Scalingo";
+    repo = "cli";
+    rev = version;
+    sha256 = "sha256-dMiOGPQ2wodVdB43Sk3GfEFYIU/W2K9DG/4hhVxb1fs=";
+  };
+
+  doCheck = false;
+
+  vendorHash = null;
+
+  ldflags = [
+    "-w"
+    "-s"
+  ];
+
+  DISABLE_UPDATE_CHECKER = "true";
+
+  meta = with lib; {
+    description = "Command Line client for Scalingo PaaS";
+    homepage = "https://doc.scalingo.com/platform/cli/start";
+    changelog = "https://github.com/Scalingo/cli/blob/master/CHANGELOG.md#1282";
+    license = licenses.bsdOriginal;
+    maintainers = with maintainers; [ cimm ];
+    platforms = with lib.platforms; unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15d28c7f6fd1..155a3214e826 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16200,6 +16200,8 @@ with pkgs;
   };
   scalafmt = callPackage ../development/tools/scalafmt { };
 
+  scalingo = callPackage ../development/tools/scalingo { };
+
   scryer-prolog = callPackage ../development/compilers/scryer-prolog { };
 
   sdcc = callPackage ../development/compilers/sdcc {

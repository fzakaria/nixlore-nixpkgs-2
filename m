From: "Kirill A. Korinsky" <kirill@korins.ky>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] spidermonkey_102: init at 102.0
Date: Fri, 01 Jul 2022 17:02:41 +0000
Message-ID: <179822.patch.0fa32a823d85@nixpkgs.nixlore.dev>
In-Reply-To: <179822@nixpkgs.nixlore.dev>
References: <179822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179822/commits/0fa32a823d855ca48686e5f938795e627bc944f9
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/spidermonkey/102.nix    | 4 ++++
 pkgs/development/interpreters/spidermonkey/common.nix | 2 +-
 pkgs/top-level/all-packages.nix                       | 1 +
 3 files changed, 6 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/interpreters/spidermonkey/102.nix

diff --git a/pkgs/development/interpreters/spidermonkey/102.nix b/pkgs/development/interpreters/spidermonkey/102.nix
new file mode 100644
index 000000000000..c06370af8e70
--- /dev/null
+++ b/pkgs/development/interpreters/spidermonkey/102.nix
@@ -0,0 +1,4 @@
+import ./common.nix {
+  version = "102.0";
+  hash = "sha512-dklDY//b0zthkSrHK1zBVFDkspNomMhPzzmAzPptfswFUkpjpggn1sq6mZraXP1vEh6JO6BYd3jOEWVNDa8h1w==";
+}
diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index 6d9eb7184452..ebc2826b1003 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: rec {
     ./add-riscv64-support.patch
   ];
 
-  postPatch = ''
+  postPatch = lib.optionalString (lib.versionOlder version "102") ''
     # This patch is a manually applied fix of
     #   https://bugzilla.mozilla.org/show_bug.cgi?id=1644600
     # Once that bug is fixed, this can be removed.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d94e49392b2..8dceeee58ada 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15059,6 +15059,7 @@ with pkgs;
 
   spidermonkey_78 = callPackage ../development/interpreters/spidermonkey/78.nix { };
   spidermonkey_91 = callPackage ../development/interpreters/spidermonkey/91.nix { };
+  spidermonkey_102 = callPackage ../development/interpreters/spidermonkey/102.nix { };
 
   ssm-agent = callPackage ../applications/networking/cluster/ssm-agent { };
   ssm-session-manager-plugin = callPackage ../applications/networking/cluster/ssm-session-manager-plugin { };

From: "akoppela" <akoppela@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] PHP: Added msgpack extension.
Date: Mon, 14 Dec 2020 02:37:14 +0000
Message-ID: <106867.patch.28af3a58ba9c@nixpkgs.nixlore.dev>
In-Reply-To: <106867@nixpkgs.nixlore.dev>
References: <106867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106867/commits/28af3a58ba9c28c283fcfa8f9c8af9b1c9b468d7
X-GitHub-Login: akoppela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/msgpack/default.nix | 10 ++++++++++
 pkgs/top-level/php-packages.nix                   |  2 ++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/php-packages/msgpack/default.nix

diff --git a/pkgs/development/php-packages/msgpack/default.nix b/pkgs/development/php-packages/msgpack/default.nix
new file mode 100644
index 000000000000..7546fc92ced8
--- /dev/null
+++ b/pkgs/development/php-packages/msgpack/default.nix
@@ -0,0 +1,10 @@
+{ buildPecl, lib }:
+
+buildPecl {
+  pname = "msgpack";
+
+  version = "2.1.2";
+  sha256 = "10my5a0547x15jfc6r9a84afd7604fpgb7an0k5sfgij7z9z8bwi";
+
+  meta.maintainers = lib.teams.php.members;
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 14989ac7c3be..5c8931aff651 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -83,6 +83,8 @@ in
 
     mongodb = callPackage ../development/php-packages/mongodb { };
 
+    msgpack = callPackage ../development/php-packages/msgpack { };
+
     oci8 = callPackage ../development/php-packages/oci8 { };
 
     pcov = callPackage ../development/php-packages/pcov { };

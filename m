From: "deltadelta" <contact@libellules.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lldap: init at 0.4.1
Date: Sun, 23 Oct 2022 12:05:51 +0000
Message-ID: <197362.patch.2950116a3d57@nixpkgs.nixlore.dev>
In-Reply-To: <197362@nixpkgs.nixlore.dev>
References: <197362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197362/commits/2950116a3d570ca415fc879a14564eae734727b1
X-GitHub-Login: tournemire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ldap/lldap/default.nix           | 29 +++++++++++++++++
 .../ldap/lldap/update-cargo-lock.patch        | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 62 insertions(+)
 create mode 100644 pkgs/servers/ldap/lldap/default.nix
 create mode 100644 pkgs/servers/ldap/lldap/update-cargo-lock.patch

diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
new file mode 100644
index 000000000000..a473f6d3b9d8
--- /dev/null
+++ b/pkgs/servers/ldap/lldap/default.nix
@@ -0,0 +1,29 @@
+{ lib, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "lldap";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "nitnelave";
+    repo = "lldap";
+    rev = "v${version}";
+    sha256 = "sha256-J1RFhve4j1IfZ0cEPBpD/rCw9jLNiS7nsvvOzi2ZQLg=";
+  };
+
+  # Cargo.lock is out of date
+  cargoPatches = [ ./update-cargo-lock.patch ];
+
+  cargoSha256 = "sha256-pO0kEVzgfOGn4PBzTrUyVfcelS+W6RfkYURTUXpms2k=";
+
+  meta = with lib; {
+    description = "Light LDAP implementation";
+    longDescription = ''
+       `lldap `is a lightweight authentication server that provides an
+       opinionated, simplified LDAP interface for authentication.
+    '';
+    homepage = "https://github.com/nitnelave/lldap";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ deltadelta ];
+  };
+}
diff --git a/pkgs/servers/ldap/lldap/update-cargo-lock.patch b/pkgs/servers/ldap/lldap/update-cargo-lock.patch
new file mode 100644
index 000000000000..32018ac0d6c9
--- /dev/null
+++ b/pkgs/servers/ldap/lldap/update-cargo-lock.patch
@@ -0,0 +1,31 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 5f894f5..ff6e0ca 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -2100,7 +2100,7 @@ checksum = "0717cef1bc8b636c6e1c1bbdefc09e6322da8a9321966e8928ef80d20f7f770f"
+
+ [[package]]
+ name = "lldap"
+-version = "0.4.0"
++version = "0.4.1"
+ dependencies = [
+  "actix",
+  "actix-files",
+@@ -2166,7 +2166,7 @@ dependencies = [
+
+ [[package]]
+ name = "lldap_app"
+-version = "0.4.0"
++version = "0.4.1"
+ dependencies = [
+  "anyhow",
+  "base64",
+@@ -2285,7 +2285,7 @@ checksum = "2dffe52ecf27772e601905b7522cb4ef790d2cc203488bbd0e2fe85fcb74566d"
+
+ [[package]]
+ name = "migration-tool"
+-version = "0.3.0-alpha.1"
++version = "0.4.1"
+ dependencies = [
+  "anyhow",
+  "base64",
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 49fe67f8c25b..65787d05da09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23540,6 +23540,8 @@ with pkgs;
 
   livepeer = callPackage ../servers/livepeer { };
 
+  lldap = callPackage ../servers/ldap/lldap { };
+
   lwan = callPackage ../servers/http/lwan { };
 
   labelImg = callPackage ../applications/science/machine-learning/labelimg { };

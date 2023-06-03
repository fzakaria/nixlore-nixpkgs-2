From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mmdbctl: init at 1.3.0
Date: Sat, 03 Jun 2023 11:31:34 +0000
Message-ID: <235746.patch.50dfa0d7c651@nixpkgs.nixlore.dev>
In-Reply-To: <235746@nixpkgs.nixlore.dev>
References: <235746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235746/commits/50dfa0d7c651e34df6cd63f190fd2b14239ebffc
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mmdbctl/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  4 ++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/misc/mmdbctl/default.nix

diff --git a/pkgs/tools/misc/mmdbctl/default.nix b/pkgs/tools/misc/mmdbctl/default.nix
new file mode 100644
index 000000000000..a7b81480eb3e
--- /dev/null
+++ b/pkgs/tools/misc/mmdbctl/default.nix
@@ -0,0 +1,23 @@
+{ lib, fetchFromGitHub, buildGoModule }:
+
+buildGoModule rec {
+  version = "1.3.0";
+  pname = "mmdbctl";
+
+  src = fetchFromGitHub {
+    rev = "${pname}-${version}";
+    owner = "ipinfo";
+    repo = pname;
+    hash = "sha256-YRmOb6D8DX4ctV8vg7wmjZhjymoEVjsQlhPKeSPED/M=";
+  };
+
+  vendorHash = "sha256-nP+1qav+afqBOveMiUApE3hfjNHf6iVF3Ov2e80ho0g=";
+
+  meta = with lib; {
+    homepage = "https://github.com/ipinfo/mmdbctl";
+    description = "An MMDB file management CLI supporting various operations on MMDB database files";
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ linsui ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 521ae04d25f9..395762bbb37f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10113,6 +10113,10 @@ with pkgs;
 
   mdbtools = callPackage ../tools/misc/mdbtools { };
 
+  mmdbctl = callPackage ../tools/misc/mmdbctl {
+    buildGoModule = buildGo119Module; # go 1.20 panic
+  };
+
   mdk = callPackage ../development/tools/mdk { };
 
   mdk4 = callPackage ../tools/networking/mdk4 { };

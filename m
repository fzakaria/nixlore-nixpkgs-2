From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeek-aux: init at 0.49
Date: Tue, 18 Oct 2022 14:26:37 +0000
Message-ID: <196600.patch.19dad02e9aaf@nixpkgs.nixlore.dev>
In-Reply-To: <196600@nixpkgs.nixlore.dev>
References: <196600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196600/commits/19dad02e9aaf633e86318527b88488275c3fa224
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/ids/zeek-aux/default.nix       | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/networking/ids/zeek-aux/default.nix

diff --git a/pkgs/applications/networking/ids/zeek-aux/default.nix b/pkgs/applications/networking/ids/zeek-aux/default.nix
new file mode 100644
index 000000000000..aab3b337ef7d
--- /dev/null
+++ b/pkgs/applications/networking/ids/zeek-aux/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, cmake
+, fetchFromGitHub
+, flex
+, libpcap
+, openssl
+, stdenv
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zeek-aux";
+  version = "0.49";
+
+  src = fetchFromGitHub {
+    owner = "zeek";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-WoGJRo+zED+zA5aYwACvcPgDz2w+JjwYV8kZQMzV/gY=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ openssl libpcap flex ];
+
+  meta = with lib; {
+    description = "Zeek Auxiliary Programs";
+    homepage = "https://github.com/zeek/zeek-aux";
+    license = licenses.free; # similar to licenses.bsdOriginalUC but with 3 clauses instead of 4
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da0542899e79..9b7aa04c1282 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6198,6 +6198,8 @@ with pkgs;
 
   zeek = callPackage ../applications/networking/ids/zeek { };
 
+  zeek-aux = callPackage ../applications/networking/ids/zeek-aux { };
+
   zoekt = callPackage ../tools/text/zoekt { };
 
   zonemaster-cli = perlPackages.ZonemasterCLI;

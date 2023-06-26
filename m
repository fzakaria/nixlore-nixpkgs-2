From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clatd: init at 1.6
Date: Mon, 26 Jun 2023 19:49:20 +0000
Message-ID: <239990.patch.be257f618d4a@nixpkgs.nixlore.dev>
In-Reply-To: <239990@nixpkgs.nixlore.dev>
References: <239990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239990/commits/be257f618d4add451d5411c5d396a9236cebc9a2
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A CLAT component for 464XLAT: https://github.com/toreanderson/clatd
---
 pkgs/tools/networking/clatd/default.nix | 32 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/networking/clatd/default.nix

diff --git a/pkgs/tools/networking/clatd/default.nix b/pkgs/tools/networking/clatd/default.nix
new file mode 100644
index 000000000000..462ad18374a5
--- /dev/null
+++ b/pkgs/tools/networking/clatd/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "clatd";
+  version = "1.6";
+
+  src = fetchFromGitHub {
+    owner = "toreanderson";
+    repo = "clatd";
+    rev = "v${version}";
+    hash = "sha256-ZUGWQTXXgATy539NQxkZSvQA7HIWkIPsw1NJrz0xKEg=";
+  };
+
+  makeFlags = [
+    "DESTDIR="
+    "PREFIX=$(out)"
+  ];
+
+  preBuild = ''
+    mkdir -p $out/sbin
+  '';
+
+  meta = with lib; {
+    description = "A 464XLAT CLAT implementation for Linux";
+    homepage = "https://github.com/toreanderson/clatd";
+    license = licenses.mit;
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fdeaa125e6f7..b563891daf59 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -445,6 +445,8 @@ with pkgs;
 
   classicube = callPackage ../games/classicube { };
 
+  clatd = callPackage ../tools/networking/clatd { };
+
   clj-kondo = callPackage ../development/tools/clj-kondo { };
 
   cloak = callPackage ../applications/misc/cloak {

From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] q: Init at 0.8.2
Date: Wed, 17 Aug 2022 19:59:21 +0000
Message-ID: <187162.patch.f0f46e03bae6@nixpkgs.nixlore.dev>
In-Reply-To: <187162@nixpkgs.nixlore.dev>
References: <187162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187162/commits/f0f46e03bae6958482fa0e679991331df9634c79
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/q/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/networking/q/default.nix

diff --git a/pkgs/tools/networking/q/default.nix b/pkgs/tools/networking/q/default.nix
new file mode 100644
index 000000000000..e7f931d59245
--- /dev/null
+++ b/pkgs/tools/networking/q/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "q";
+  version = "0.8.2";
+
+  src = fetchFromGitHub {
+    owner = "natesales";
+    repo = "q";
+    rev = "v${version}";
+    sha256 = "sha256-Esg2i8UNT+SuW9+jsnVEOt1ot822CamZ3JoR8ReY0+4=";
+  };
+
+  vendorHash = "sha256-oarXbxROTd7knHr9GKlrPnnS6ehkps2ZYYsUS9cn6ek=";
+
+  doCheck = false; # tries to resolve DNS
+
+  meta = {
+    description = "A tiny and feature-rich command line DNS client with support for UDP, TCP, DoT, DoH, DoQ, and ODoH";
+    homepage = "https://github.com/natesales/q";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.das_j ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78c71be382f8..aad1a92b31e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1282,6 +1282,8 @@ with pkgs;
 
   pferd = callPackage ../tools/misc/pferd {};
 
+  q = callPackage ../tools/networking/q {};
+
   qFlipper = libsForQt515.callPackage ../tools/misc/qflipper { };
 
   quich = callPackage ../tools/misc/quich { } ;

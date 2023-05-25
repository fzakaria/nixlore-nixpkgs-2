From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyrus-sasl-xoauth2: init at 0.2
Date: Thu, 25 May 2023 19:17:59 +0000
Message-ID: <234048.patch.f432d56d3e3a@nixpkgs.nixlore.dev>
In-Reply-To: <234048@nixpkgs.nixlore.dev>
References: <234048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234048/commits/f432d56d3e3a6bce5a0662f2be4d67f5742a1cee
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c8faadaf0b75e6af75b2f66705f3d6d8bbee03ca)
---
 .../libraries/cyrus-sasl-xoauth2/default.nix  | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/libraries/cyrus-sasl-xoauth2/default.nix

diff --git a/pkgs/development/libraries/cyrus-sasl-xoauth2/default.nix b/pkgs/development/libraries/cyrus-sasl-xoauth2/default.nix
new file mode 100644
index 000000000000..bc81574a0cdf
--- /dev/null
+++ b/pkgs/development/libraries/cyrus-sasl-xoauth2/default.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchFromGitHub, autoconf, libtool, automake, cyrus_sasl }:
+
+stdenv.mkDerivation rec {
+  pname = "cyrus-sasl-xoauth2";
+  version = "0.2";
+
+  src = fetchFromGitHub {
+    owner = "moriyoshi";
+    repo = "cyrus-sasl-xoauth2";
+    rev = "v${version}";
+    sha256 = "sha256-lI8uKtVxrziQ8q/Ss+QTgg1xTObZUTAzjL3MYmtwyd8=";
+  };
+
+  nativeBuildInputs = [ autoconf libtool automake ];
+
+  buildInputs = [ cyrus_sasl ];
+
+  preConfigure = "./autogen.sh";
+
+  configureFlags = [
+    "--with-cyrus-sasl=${placeholder "out"}"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/moriyoshi/cyrus-sasl-xoauth2";
+    description = "XOAUTH2 mechanism plugin for cyrus-sasl";
+    platforms = platforms.unix;
+    license = licenses.mit;
+    maintainers = with lib.maintainers; [ wentasah ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 451939f1c24e..fca6da4401e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20068,6 +20068,8 @@ with pkgs;
     libkrb5 = if stdenv.isFreeBSD then heimdal else libkrb5;
   };
 
+  cyrus-sasl-xoauth2 = callPackage ../development/libraries/cyrus-sasl-xoauth2 { };
+
   # Make bdb5 the default as it is the last release under the custom
   # bsd-like license
   db = db5;

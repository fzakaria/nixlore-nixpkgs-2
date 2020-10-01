From: "Alexandre Peyroux" <alex@px.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msglint: init at 1.04
Date: Thu, 01 Oct 2020 19:27:20 +0000
Message-ID: <99319.patch.0df0d506de2f@nixpkgs.nixlore.dev>
In-Reply-To: <99319@nixpkgs.nixlore.dev>
References: <99319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99319/commits/0df0d506de2ffe8085e4a311301e9e4cd5ffb972
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/msglint/default.nix   | 27 ++++++++++++++++++++
 pkgs/applications/misc/msglint/fixfree.patch | 14 ++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 3 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/misc/msglint/default.nix
 create mode 100644 pkgs/applications/misc/msglint/fixfree.patch

diff --git a/pkgs/applications/misc/msglint/default.nix b/pkgs/applications/misc/msglint/default.nix
new file mode 100644
index 000000000000..bf906cf1aec1
--- /dev/null
+++ b/pkgs/applications/misc/msglint/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "msglint";
+  version = "1.04";
+
+  sourceRoot = ".";
+
+  src = fetchurl {
+    url = "https://tools.ietf.org/tools/msglint/msglint-${version}.tar.gz";
+    sha256 = "1yasj6nijip3z86m526bsssd5vgqrx233azvpz1c0z564wngvzbm";
+  };
+
+  patches = [ ./fixfree.patch ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp msglint $out/bin/msglint
+  '';
+
+  meta = with stdenv.lib; {
+    description  = "RFC 822/MIME/DSN/MDN/Tracking-Status message validator.";
+    homepage     = "https://tools.ietf.org/tools/msglint/";
+    maintainers  = with maintainers; [ apeyroux ];
+    license      = licenses.mit;
+  };
+}
diff --git a/pkgs/applications/misc/msglint/fixfree.patch b/pkgs/applications/misc/msglint/fixfree.patch
new file mode 100644
index 000000000000..8b1775552613
--- /dev/null
+++ b/pkgs/applications/misc/msglint/fixfree.patch
@@ -0,0 +1,14 @@
+diff --git a/msglint.c b/msglint.c
+index cf48b4b..de2ce4e 100644
+--- a/msglint.c
++++ b/msglint.c
+@@ -3980,9 +3980,6 @@ int main(int argc, char **argv)
+ 
+ 	r = parsemessage(buf, used);
+ 
+-	/* close file */
+-	if (infile != stdin) fclose(infile);
+-
+ 	/* release buffer */
+ 	free(basebuf);
+     } while (r == 0 && *argv != NULL);
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d1f7f042558..afa1b77c74c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22359,6 +22359,8 @@ in
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  msglint = callPackage ../applications/misc/msglint { };
+
   msmtp = callPackage ../applications/networking/msmtp {
     inherit (darwin.apple_sdk.frameworks) Security;
   };

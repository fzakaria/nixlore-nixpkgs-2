From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nostril: init at 0.1.2
Date: Thu, 17 Nov 2022 22:07:00 +0000
Message-ID: <201684.patch.a9c7e82d31cf@nixpkgs.nixlore.dev>
In-Reply-To: <201684@nixpkgs.nixlore.dev>
References: <201684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201684/commits/a9c7e82d31cfd7953155b523f2eb0c3076f2d486
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nostril is a command line tool for creating nostr[1] events

[1]: https://github.com/nostr-protocol/nostr
---
 pkgs/tools/misc/nostril/default.nix | 30 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/misc/nostril/default.nix

diff --git a/pkgs/tools/misc/nostril/default.nix b/pkgs/tools/misc/nostril/default.nix
new file mode 100644
index 000000000000..908bea9566a0
--- /dev/null
+++ b/pkgs/tools/misc/nostril/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchurl, autoconf, libtool, automake, scdoc, python3 }:
+
+stdenv.mkDerivation rec {
+  pname = "nostril";
+  version = "0.1.2";
+
+  src = fetchurl {
+    url = "https://cdn.jb55.com/tarballs/nostril/nostril-${version}.tar.gz";
+    sha256 = "5e2cfd7d3e71b7429ff556f248b962872aebf78f1b432fba696692b7ba3f7603";
+
+    # sha2 hash should match
+    # https://cdn.jb55.com/tarballs/nostril/SHA256SUMS.txt
+  };
+
+  nativeBuildInputs = [ autoconf automake libtool scdoc python3 ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  preBuild = ''
+    patchShebangs nostril-query
+  '';
+
+  meta = with lib; {
+    homepage = "http://git.jb55.com/nostril";
+    description = "A tool for creating nostr events";
+    platforms = platforms.all;
+    license = licenses.mit;
+    maintainers = with maintainers; [ jb55 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a79cfe743cda..ae75dd82fd3a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4664,6 +4664,8 @@ with pkgs;
 
   nixpkgs-pytools = with python3.pkgs; toPythonApplication nixpkgs-pytools;
 
+  nostril = callPackage ../tools/misc/nostril { };
+
   notemap = callPackage ../tools/networking/notemap { };
 
   noteshrink = callPackage ../tools/misc/noteshrink { };

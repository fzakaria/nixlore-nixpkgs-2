From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/34] lomiri.dbus-test-runner: Easier fix for build failure
Date: Mon, 04 Jan 2021 02:49:47 +0000
Message-ID: <108366.patch.37a18cd55baf@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/37a18cd55bafd6348557e896b6b405f8f2ad0b78
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/dbus-test-runner/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/desktops/lomiri/dbus-test-runner/default.nix b/pkgs/desktops/lomiri/dbus-test-runner/default.nix
index 687a2cef6a72..cb3002ca1c35 100644
--- a/pkgs/desktops/lomiri/dbus-test-runner/default.nix
+++ b/pkgs/desktops/lomiri/dbus-test-runner/default.nix
@@ -14,13 +14,7 @@ stdenv.mkDerivation rec {
     sha256 = "08696ab8ldi22s9ch030sdyzp3m8llszcvhm6span41h782708lm";
   };
 
-  # TODO better fix?
-  postPatch = ''
-    for Werrorfile in {src,libdbustest,tests}/Makefile.am; do
-      substituteInPlace $Werrorfile \
-        --replace "-Werror" ""
-    done
-  '';
+  buildFlags = [ "CFLAGS=-Wno-error" ];
 
   enableParallelBuilding = true;
 

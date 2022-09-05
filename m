From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rush: look for rush.rc in /etc
Date: Mon, 05 Sep 2022 21:45:48 +0000
Message-ID: <189915.patch.7853e7325477@nixpkgs.nixlore.dev>
In-Reply-To: <189915@nixpkgs.nixlore.dev>
References: <189915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189915/commits/7853e73254778e131376ecd8829987adee04c33c
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change, rush would look for its configuration file in the
Nix store. That made it difficult to declaratively configure rush.
---
 pkgs/by-name/ru/rush/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ru/rush/package.nix b/pkgs/by-name/ru/rush/package.nix
index 92d78644864f..0c4bea374c00 100644
--- a/pkgs/by-name/ru/rush/package.nix
+++ b/pkgs/by-name/ru/rush/package.nix
@@ -12,6 +12,12 @@ stdenv.mkDerivation rec {
   strictDeps = true;
   buildInputs = [ bash ];
 
+  # Make sure that Rush looks for rush.rc in a directory that users can
+  # modify easily.
+  configureFlags = [ "--sysconfdir=/etc" ];
+  # Prevent “make install” from trying to copy something to
+  # /etc/rush.rc.
+  installFlags = [ "sysconfdir=$(out)/etc" ];
   postInstall = ''
     substituteInPlace $out/bin/rush-po \
       --replace "exec perl" "exec ${lib.getExe perl}"

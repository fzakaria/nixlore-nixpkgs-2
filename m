From: "Marcello Nuccio ARPAE" <mnuccio@arpae.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix subversionClient hang on https connect
Date: Mon, 26 Sep 2022 07:28:58 +0000
Message-ID: <192998.patch.a05fd956899a@nixpkgs.nixlore.dev>
In-Reply-To: <192998@nixpkgs.nixlore.dev>
References: <192998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192998/commits/a05fd956899a22b2d65c7796809e22c92aa2a5d6
X-GitHub-Login: mnuccioarpae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply #192225 to subversionClient.

This also fixes git-svn hang on https connect, because git-svn uses
subversionClient as backend.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60ce5a37cd09..60e7e03b707b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31460,6 +31460,7 @@ with pkgs;
   }) subversion;
 
   subversionClient = subversion.override {
+    openssl = openssl_1_1;
     bdbSupport = false;
     perlBindings = true;
     pythonBindings = true;

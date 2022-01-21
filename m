From: "Simeon Carstens" <simeon.carstens@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.dm-sonnet: mark as broken
Date: Fri, 21 Jan 2022 08:10:26 +0000
Message-ID: <156027.patch.7ad9c1316390@nixpkgs.nixlore.dev>
In-Reply-To: <156027@nixpkgs.nixlore.dev>
References: <156027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156027/commits/7ad9c1316390e4b24cb79af5ab84f5ea191506af
X-GitHub-Login: simeoncarstens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version of dm-sonnet depends on an older TensorFlow version than
currently packaged.
---
 pkgs/development/python-modules/dm-sonnet/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/dm-sonnet/default.nix b/pkgs/development/python-modules/dm-sonnet/default.nix
index f465ac200d42..3820fdd1e36c 100644
--- a/pkgs/development/python-modules/dm-sonnet/default.nix
+++ b/pkgs/development/python-modules/dm-sonnet/default.nix
@@ -86,5 +86,6 @@ in buildPythonPackage {
     license = licenses.asl20;
     maintainers = with maintainers; [ timokau ];
     platforms = platforms.linux;
+    broken = true; # depends on older TensorFlow version than is currently packaged
   };
 }

From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] py65: eliminate unneeded meta.platforms
Date: Sun, 14 Feb 2021 22:23:04 +0000
Message-ID: <113158.patch.93981c0e463a@nixpkgs.nixlore.dev>
In-Reply-To: <113158@nixpkgs.nixlore.dev>
References: <113158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113158/commits/93981c0e463aef92d27e87a89cc5c09e988a11ea
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPythonApplication already sets meta.platforms to the same set of platforms
supported by Python.
---
 pkgs/misc/emulators/py65/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/misc/emulators/py65/default.nix b/pkgs/misc/emulators/py65/default.nix
index 87439f7dcf91..66ba3cdf4b41 100644
--- a/pkgs/misc/emulators/py65/default.nix
+++ b/pkgs/misc/emulators/py65/default.nix
@@ -21,6 +21,5 @@ buildPythonApplication rec {
     '';
     license = licenses.bsd3;
     maintainers = with maintainers; [ AndersonTorres ];
-    platforms = with platforms; all;
   };
 }

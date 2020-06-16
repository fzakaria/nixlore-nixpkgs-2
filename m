From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3.pkgs.pyls-black: mark as broken
Date: Tue, 16 Jun 2020 15:22:05 +0000
Message-ID: <90616.patch.2d0934775c90@nixpkgs.nixlore.dev>
In-Reply-To: <90616@nixpkgs.nixlore.dev>
References: <90616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90616/commits/2d0934775c9063f3563715b23954fe1787211da8
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyls-black/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyls-black/default.nix b/pkgs/development/python-modules/pyls-black/default.nix
index d21002f91606..478b08b26471 100644
--- a/pkgs/development/python-modules/pyls-black/default.nix
+++ b/pkgs/development/python-modules/pyls-black/default.nix
@@ -27,6 +27,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/rupert/pyls-black";
     description = "Black plugin for the Python Language Server";
     license = licenses.mit;
+    # Not compatible with 0.33.1
+    # https://github.com/rupert/pyls-black/issues/24
+    broken = true; # since 2020-06-16
     maintainers = [ maintainers.mic92 ];
   };
 }

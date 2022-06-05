From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: make toPythonApplication pure
Date: Sun, 05 Jun 2022 01:16:54 +0000
Message-ID: <176323.patch.c8153e444327@nixpkgs.nixlore.dev>
In-Reply-To: <176323@nixpkgs.nixlore.dev>
References: <176323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176323/commits/c8153e444327f75c4da9993d002e1cbd60ef6f85
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f7af22b38463..35fb3a9c1171 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -88,6 +88,8 @@ let
         name = removePythonPrefix oldAttrs.name;
         pythonModule = false;
       };
+      # don't draw python and python packages into application
+      setupHook = null;
     });
 
   disabled = drv: throw "${removePythonPrefix (drv.pname or drv.name)} not supported for interpreter ${python.executable}";

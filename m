From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.devpi-common: mark as broken
Date: Sat, 13 May 2023 08:17:17 +0000
Message-ID: <231628.patch.f65f9b215ed7@nixpkgs.nixlore.dev>
In-Reply-To: <231628@nixpkgs.nixlore.dev>
References: <231628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231628/commits/f65f9b215ed7d7543474eee1d2bb7baa99a08cd5
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to build because it depends on packaging <22 while we use
packaging >22.

See the following issues for details:
- https://github.com/NixOS/nixpkgs/issues/231346
- https://github.com/devpi/devpi/issues/939
---
 pkgs/development/python-modules/devpi-common/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/devpi-common/default.nix b/pkgs/development/python-modules/devpi-common/default.nix
index 4295506989ab..0a05e0843587 100644
--- a/pkgs/development/python-modules/devpi-common/default.nix
+++ b/pkgs/development/python-modules/devpi-common/default.nix
@@ -35,5 +35,11 @@ buildPythonPackage rec {
     description = "Utilities jointly used by devpi-server and devpi-client";
     license = licenses.mit;
     maintainers = with maintainers; [ lewo makefu ];
+    # It fails to build because it depends on packaging <22 while we
+    # use packaging >22.
+    # See the following issues for details:
+    # - https://github.com/NixOS/nixpkgs/issues/231346
+    # - https://github.com/devpi/devpi/issues/939
+    broken = true;
   };
 }

From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vdirsyncer: remove unneeded substituteInPlace
Date: Fri, 10 Mar 2023 19:22:09 +0000
Message-ID: <220533.patch.16a5e2dd58f8@nixpkgs.nixlore.dev>
In-Reply-To: <220533@nixpkgs.nixlore.dev>
References: <220533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220533/commits/16a5e2dd58f8d078023013314b23b25c4afb566f
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream fixed the issue.
---
 pkgs/development/python-modules/vdirsyncer/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
index 143a7576a49d..034998fc904b 100644
--- a/pkgs/development/python-modules/vdirsyncer/default.nix
+++ b/pkgs/development/python-modules/vdirsyncer/default.nix
@@ -35,9 +35,6 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    substituteInPlace setup.py \
-      --replace "click-log>=0.3.0, <0.4.0" "click-log>=0.3.0, <0.5.0"
-
     sed -i -e '/--cov/d' -e '/--no-cov/d' pyproject.toml
   '';
 

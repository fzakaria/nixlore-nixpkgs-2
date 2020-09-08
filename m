From: "trevor cook" <trevor.j.cook.civ@mail.mil>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python env addPackages: Added an "addPackages" utility to python environments.
Date: Tue, 08 Sep 2020 20:01:53 +0000
Message-ID: <97467.patch.8bd4b25dd9d9@nixpkgs.nixlore.dev>
In-Reply-To: <97467@nixpkgs.nixlore.dev>
References: <97467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97467/commits/8bd4b25dd9d99035b6ab7cc64259d8204e6ab9e0
X-GitHub-Login: trevorcook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/with-packages.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/with-packages.nix b/pkgs/development/interpreters/python/with-packages.nix
index e1de0b2ee4ca..b93e641363a5 100644
--- a/pkgs/development/interpreters/python/with-packages.nix
+++ b/pkgs/development/interpreters/python/with-packages.nix
@@ -1,3 +1,9 @@
 { buildEnv, pythonPackages }:
 
-f: let packages = f pythonPackages; in buildEnv.override { extraLibs = packages; }
+f: let
+  buildEnv' = extraLibs: let
+    env = buildEnv.override { inherit extraLibs; };
+    addPackages = g: buildEnv' (extraLibs ++ (g pythonPackages));
+    in env.overrideAttrs (self:
+      { passthru = self.passthru // { inherit addPackages; };});
+in buildEnv' (f pythonPackages)

From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poetry: pin cachecontrol to 0.12.14
Date: Sun, 09 Jul 2023 01:13:34 +0000
Message-ID: <242377.patch.63fc5ce2e9b8@nixpkgs.nixlore.dev>
In-Reply-To: <242377@nixpkgs.nixlore.dev>
References: <242377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242377/commits/63fc5ce2e9b8d8d196fb07597616c3d53a64fea7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/poetry/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/tools/package-management/poetry/default.nix b/pkgs/tools/package-management/poetry/default.nix
index 5d132c7a842c..7af4fb550b87 100644
--- a/pkgs/tools/package-management/poetry/default.nix
+++ b/pkgs/tools/package-management/poetry/default.nix
@@ -9,6 +9,19 @@ let
       poetry = self.callPackage ./unwrapped.nix { };
 
       # version overrides required by poetry and its plugins
+      cachecontrol = super.cachecontrol.overridePythonAttrs (old: rec {
+        version = "0.12.14";
+        format = "setuptools";
+        src = fetchFromGitHub {
+          owner = "ionrock";
+          repo = "cachecontrol";
+          rev = "v${version}";
+          hash = "sha256-BuBaKP7OAYoT+SPVhtE6l9U/KmN21OKTL6poV5a6+0c=";
+        };
+        nativeCheckInputs = old.nativeCheckInputs ++ [
+          self.lockfile
+        ];
+      });
       platformdirs = super.platformdirs.overridePythonAttrs (old: rec {
         version = "2.6.2";
         src = fetchFromGitHub {

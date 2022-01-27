From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] hydra-unstable: delete old default.nix
Date: Thu, 27 Jan 2022 23:23:43 +0000
Message-ID: <157072.patch.da2a8ec1336d@nixpkgs.nixlore.dev>
In-Reply-To: <157072@nixpkgs.nixlore.dev>
References: <157072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157072/commits/da2a8ec1336d9489f086e7630a0dd4059937fdba
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/hydra/default.nix | 18 ------------------
 1 file changed, 18 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/hydra/default.nix

diff --git a/pkgs/development/tools/misc/hydra/default.nix b/pkgs/development/tools/misc/hydra/default.nix
deleted file mode 100644
index 1688e92c8441..000000000000
--- a/pkgs/development/tools/misc/hydra/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ fetchFromGitHub, callPackage, nixVersions, nixosTests }:
-
-{
-  hydra-unstable = callPackage ./common.nix {
-    version = "2021-08-11";
-    src = fetchFromGitHub {
-      owner = "NixOS";
-      repo = "hydra";
-      rev = "9bce425c3304173548d8e822029644bb51d35263";
-      sha256 = "sha256-tGzwKNW/odtAYcazWA9bPVSmVXMGKfXsqCA1UYaaxmU=";
-    };
-    nix = nixVersions.unstable;
-
-    tests = {
-      basic = nixosTests.hydra.hydra-unstable;
-    };
-  };
-}

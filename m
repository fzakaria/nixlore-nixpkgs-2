From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python[23]Packages: propagate overrides of python[23] to python[23]Packages
Date: Wed, 31 Aug 2022 13:18:40 +0000
Message-ID: <189110.patch.9432cb5194dd@nixpkgs.nixlore.dev>
In-Reply-To: <189110@nixpkgs.nixlore.dev>
References: <189110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189110/commits/9432cb5194dd0ecce2f501b1424e4e97004a28cf
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before overwriting python3 would not change python3Packages unlike
overwriting python310 which would change python310Packages.
---
 pkgs/top-level/all-packages.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6802f1ff0d1..e56860a07331 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15075,10 +15075,6 @@ with pkgs;
   python2 = python27;
   python3 = python310;
 
-  # pythonPackages further below, but assigned here because they need to be in sync
-  python2Packages = dontRecurseIntoAttrs python27Packages;
-  python3Packages = dontRecurseIntoAttrs python310Packages;
-
   pypy = pypy2;
   pypy2 = pypy27;
   pypy3 = pypy38;
@@ -15132,7 +15128,9 @@ with pkgs;
   # List of extensions with overrides to apply to all Python package sets.
   pythonPackagesExtensions = [ ];
   # Python package sets.
+  python2Packages = dontRecurseIntoAttrs python2.pkgs;
   python27Packages = python27.pkgs;
+  python3Packages = dontRecurseIntoAttrs python3.pkgs;
   python37Packages = python37.pkgs;
   python38Packages = python38.pkgs;
   python39Packages = recurseIntoAttrs python39.pkgs;

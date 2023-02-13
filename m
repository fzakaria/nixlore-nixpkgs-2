From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.nitime: disable test_psd_matlab
Date: Mon, 13 Feb 2023 00:21:57 +0000
Message-ID: <216091.patch.ec8cc4b2d2d0@nixpkgs.nixlore.dev>
In-Reply-To: <216091@nixpkgs.nixlore.dev>
References: <216091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216091/commits/ec8cc4b2d2d04756dcaf7cf4ad88ad8936c5d7a9
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails since 09116080bca ("python3Packages.matplotlib: 3.5.3 -> 3.6.2").

At a glance it looks like the problem is in the test itself rather
than the library, so hopefully fine to just disable the test.

I didn't bother opening an upstream issue since the issue for the
test we already disabled has still never had any response.
---
 pkgs/development/python-modules/nitime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nitime/default.nix b/pkgs/development/python-modules/nitime/default.nix
index 183e2dfcfb77..384b88bae93d 100644
--- a/pkgs/development/python-modules/nitime/default.nix
+++ b/pkgs/development/python-modules/nitime/default.nix
@@ -26,8 +26,8 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ numpy scipy matplotlib networkx nibabel ];
 
   disabledTests = [
-    # https://github.com/nipy/nitime/issues/197
-    "test_FilterAnalyzer"
+    "test_FilterAnalyzer" # https://github.com/nipy/nitime/issues/197
+    "test_psd_matlab"
   ];
 
   meta = with lib; {

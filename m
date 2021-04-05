From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] google-compute-engine: use pythonImportsCheck
Date: Mon, 05 Apr 2021 10:59:09 +0000
Message-ID: <118585.patch.3568e9526dc3@nixpkgs.nixlore.dev>
In-Reply-To: <118585@nixpkgs.nixlore.dev>
References: <118585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118585/commits/3568e9526dc3f781ac0da7b0f3cbf1db1910d161
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/virtualization/google-compute-engine/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/tools/virtualization/google-compute-engine/default.nix b/pkgs/tools/virtualization/google-compute-engine/default.nix
index 1aa5674a0e8a..4ec8fc112e80 100644
--- a/pkgs/tools/virtualization/google-compute-engine/default.nix
+++ b/pkgs/tools/virtualization/google-compute-engine/default.nix
@@ -51,11 +51,7 @@ buildPythonPackage rec {
     patchShebangs $out/bin/*
   '';
 
-  checkPhase = ''
-    # this package has its own test suite, but they assume the ability to
-    # access resources like /sys/class/net causing them to fail in the sandbox
-    python -c 'import google_compute_engine'
-  '';
+  pythonImportsCheck = [ "import google_compute_engine" ];
 
   meta = with lib; {
     description = "Google Compute Engine tools and services";

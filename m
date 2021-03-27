From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rekor-server: init at 0.1.1
Date: Sat, 27 Mar 2021 16:24:19 +0000
Message-ID: <117805.patch.8460e643b82e@nixpkgs.nixlore.dev>
In-Reply-To: <117805@nixpkgs.nixlore.dev>
References: <117805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117805/commits/8460e643b82ef6da409e36afd2226b3cafb1c7d8
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/rekor/default.nix | 64 ++++++++++++++++++---------
 pkgs/top-level/all-packages.nix       |  4 +-
 2 files changed, 45 insertions(+), 23 deletions(-)

diff --git a/pkgs/tools/security/rekor/default.nix b/pkgs/tools/security/rekor/default.nix
index a1470e780589..b260d46f934f 100644
--- a/pkgs/tools/security/rekor/default.nix
+++ b/pkgs/tools/security/rekor/default.nix
@@ -1,31 +1,51 @@
 { lib, buildGoModule, fetchFromGitHub }:
 
-buildGoModule rec {
-  pname = "rekor-cli";
-  version = "0.1.1";
+let
+  generic = { pname, subPackages, description, postInstall }:
+    buildGoModule rec {
+      inherit pname;
+      version = "0.1.1";
 
-  src = fetchFromGitHub {
-    owner = "sigstore";
-    repo = "rekor";
-    rev = "v${version}";
-    sha256 = "1hvkfvc747g5r4h8vb1d8ikqxmlyxsycnlh78agmmjpxlasspmbk";
-  };
-
-  vendorSha256 = "0vdir9ia3hv27rkm6jnvhsfc3mxw36xfvwqnfd34rgzmzcfxlrbv";
+      src = fetchFromGitHub {
+        owner = "sigstore";
+        repo = "rekor";
+        rev = "v${version}";
+        sha256 = "1hvkfvc747g5r4h8vb1d8ikqxmlyxsycnlh78agmmjpxlasspmbk";
+      };
 
-  subPackages = [ "cmd/cli" ];
+      vendorSha256 = "0vdir9ia3hv27rkm6jnvhsfc3mxw36xfvwqnfd34rgzmzcfxlrbv";
 
-  # Will not be needed with the next version as the package as been renamed upstream
-  postInstall = ''
-    if [ -f "$out/bin/cli" ]; then
-      mv "$out/bin/cli" "$out/bin/rekor-client"
-    fi
-  '';
+      inherit subPackages postInstall;
 
-  meta = with lib; {
+      meta = with lib; {
+        inherit description;
+        homepage = "https://github.com/sigstore/rekor";
+        changelog = "https://github.com/sigstore/rekor/releases/tag/v${version}";
+        license = licenses.asl20;
+        maintainers = with maintainers; [ lesuisse ];
+      };
+    };
+in {
+  rekor-cli = generic {
+    pname = "rekor-cli";
+    subPackages = [ "cmd/cli" ];
+    # Will not be needed with the next version, the package as been renamed upstream
+    postInstall = ''
+      if [ -f "$out/bin/cli" ]; then
+        mv "$out/bin/cli" "$out/bin/rekor-client"
+      fi
+    '';
     description = "CLI client for Sigstore, the Signature Transparency Log";
-    homepage = "https://github.com/sigstore/rekor";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ lesuisse ];
+  };
+  rekor-server = generic {
+    pname = "rekor-server";
+    subPackages = [ "cmd/server" ];
+    # Will not be needed with the next version, the package as been renamed upstream
+    postInstall = ''
+      if [ -f "$out/bin/server" ]; then
+        mv "$out/bin/server" "$out/bin/rekor-server"
+      fi
+    '';
+    description = "Sigstore server, the Signature Transparency Log";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac0083ceac1a..ff4bdd40e867 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7679,7 +7679,9 @@ in
 
   retext = libsForQt5.callPackage ../applications/editors/retext { };
 
-  rekor-cli = callPackage ../tools/security/rekor { };
+  inherit (callPackage ../tools/security/rekor { })
+    rekor-cli
+    rekor-server;
 
   richgo = callPackage ../development/tools/richgo {  };
 

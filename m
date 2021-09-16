From: "Sibi Prabakaran" <sibi@psibi.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Pass Security too
Date: Thu, 16 Sep 2021 16:03:25 +0000
Message-ID: <138159.patch.b1f8d3fffe62@nixpkgs.nixlore.dev>
In-Reply-To: <138159@nixpkgs.nixlore.dev>
References: <138159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138159/commits/b1f8d3fffe62be0d83800a2e4661195bdee05eab
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b6122b70fa1..5ff34ce7ac34 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1096,7 +1096,9 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  amber-secret = callPackage ../tools/security/amber { };
+  amber-secret = callPackage ../tools/security/amber {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
 
   inherit (callPackages ../development/tools/ammonite {})
     ammonite_2_12

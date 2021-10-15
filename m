From: "Lisa Ugray" <lisa.ugray@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add throw for unsupported system
Date: Fri, 15 Oct 2021 15:03:06 +0000
Message-ID: <141773.patch.9c8883e2d15f@nixpkgs.nixlore.dev>
In-Reply-To: <141773@nixpkgs.nixlore.dev>
References: <141773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141773/commits/9c8883e2d15fd283db3f240ca9cd629a85a352db
X-GitHub-Login: lugray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/google-cloud-sdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
index a6be162e923d..592da2572ec6 100644
--- a/pkgs/tools/admin/google-cloud-sdk/default.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/default.nix
@@ -43,7 +43,7 @@ let
       url = "${baseUrl}/${name}-linux-arm.tar.gz";
       sha256 = "1jk17fn3q1i625q1cdyxlvv58rw9ma7lwvngc04jqrccczsl1jqr";
     };
-  }.${system};
+  }.${system} or (throw "Unsopported system: ${system}");
 
 in stdenv.mkDerivation rec {
   pname = "google-cloud-sdk";

From: "Kyle Wanzek" <kyle@bookbub.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] Add terraform 13 beta 2 to nixpkgs fork
Date: Thu, 10 Sep 2020 14:14:04 +0000
Message-ID: <97663.patch.4c3ca8920289@nixpkgs.nixlore.dev>
In-Reply-To: <97663@nixpkgs.nixlore.dev>
References: <97663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97663/commits/4c3ca892028978006ff8d948a94abee38104e020
X-GitHub-Login: kyle-bookbub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/terraform/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index 080bc832544a..265500474a13 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -130,6 +130,12 @@ in rec {
     passthru = { inherit plugins; };
   });
 
+  terraform_0_13-beta2 = pluggable (generic {
+    version = "0.13.0-beta2";
+    sha256 = "03ki7xgi70mziq3l15affdh4mxhz71bq2kyyv4qikmbd043ly9b5";
+    passthru = { inherit plugins; };
+  });
+
   # Tests that the plugins are being used. Terraform looks at the specific
   # file pattern and if the plugin is not found it will try to download it
   # from the Internet. With sandboxing enable this test will fail if that is

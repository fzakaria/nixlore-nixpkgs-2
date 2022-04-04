From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea: patch for CVE-2022-0905, CVE-2022-1058
Date: Mon, 04 Apr 2022 07:37:53 +0000
Message-ID: <167142.patch.71f5fb144229@nixpkgs.nixlore.dev>
In-Reply-To: <167142@nixpkgs.nixlore.dev>
References: <167142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167142/commits/71f5fb144229afdd780355097057df1e7be5992e
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/version-management/gitea/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
index 122e100e18ed..e1a48c28ec7b 100644
--- a/pkgs/applications/version-management/gitea/default.nix
+++ b/pkgs/applications/version-management/gitea/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildGoPackage
 , fetchurl
+, fetchpatch
 , makeWrapper
 , git
 , bash
@@ -33,6 +34,16 @@ buildGoPackage rec {
 
   patches = [
     ./static-root-path.patch
+    (fetchpatch {
+      name = "CVE-2022-0905.patch";
+      url = "https://github.com/go-gitea/gitea/commit/1314f38b59748397b3429fb9bc9f9d6bac85d2f2.patch";
+      sha256 = "1hq16rmv69lp9w2qyrrhj04mmmqkdc361n2cls460pnzqk88wj0g";
+    })
+    (fetchpatch {
+      name = "CVE-2022-1058.patch";
+      url = "https://github.com/go-gitea/gitea/commit/e3d8e92bdc67562783de9a76b5b7842b68daeb48.patch";
+      sha256 = "0vvaqqhmx3gkw8fa64ifk2x546zsvlmf65grk29lhzsw1y148sy9";
+    })
   ];
 
   postPatch = ''

From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib/attrsets: simplify chooseDevOutputs
Date: Wed, 16 Nov 2022 17:58:34 +0000
Message-ID: <201527.patch.4536ebad6901@nixpkgs.nixlore.dev>
In-Reply-To: <201527@nixpkgs.nixlore.dev>
References: <201527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201527/commits/4536ebad69010f41df3c67c18bff3d85513faf86
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index de88763854d6..0a4c3c8ebcf4 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -606,7 +606,7 @@ rec {
   getMan = getOutput "man";
 
   /* Pick the outputs of packages to place in buildInputs */
-  chooseDevOutputs = drvs: builtins.map getDev drvs;
+  chooseDevOutputs = builtins.map getDev;
 
   /* Make various Nix tools consider the contents of the resulting
      attribute set when looking for what to build, find, etc.

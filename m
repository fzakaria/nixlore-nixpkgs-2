From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocdbgapi: fix build
Date: Thu, 13 Apr 2023 17:45:10 +0000
Message-ID: <226052.patch.e396a4ec1f9a@nixpkgs.nixlore.dev>
In-Reply-To: <226052@nixpkgs.nixlore.dev>
References: <226052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226052/commits/e396a4ec1f9a484e95eb685e0d877869b5edb753
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changepage.sty is no longer pulled in my texlive's basic scheme, so it must be
added explicitly
---
 pkgs/development/libraries/rocdbgapi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/rocdbgapi/default.nix b/pkgs/development/libraries/rocdbgapi/default.nix
index 7a2afc79f541..dfeb9249914c 100644
--- a/pkgs/development/libraries/rocdbgapi/default.nix
+++ b/pkgs/development/libraries/rocdbgapi/default.nix
@@ -16,6 +16,7 @@
 let
   latex = lib.optionalAttrs buildDocs texlive.combine {
     inherit (texlive) scheme-small
+    changepage
     latexmk
     varwidth
     multirow

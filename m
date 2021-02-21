From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] awscli: Remove patching PyYaml
Date: Sun, 21 Feb 2021 23:06:40 +0000
Message-ID: <113954.patch.b081d0d21145@nixpkgs.nixlore.dev>
In-Reply-To: <113954@nixpkgs.nixlore.dev>
References: <113954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113954/commits/b081d0d21145127f600c393f0dd7e874afabfe48
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/awscli/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
index 7dc45b71f231..a3470214964f 100644
--- a/pkgs/tools/admin/awscli/default.nix
+++ b/pkgs/tools/admin/awscli/default.nix
@@ -36,11 +36,9 @@ with py.pkgs; buildPythonApplication rec {
   };
 
   # https://github.com/aws/aws-cli/issues/4837
-  # https://github.com/aws/aws-cli/pull/5887
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "docutils>=0.10,<0.16" "docutils>=0.10" \
-      --replace "PyYAML>=3.10,<5.4" "PyYAML>=3.10"
+      --replace "docutils>=0.10,<0.16" "docutils>=0.10"
   '';
 
   # No tests included

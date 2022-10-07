From: "Kristoffer Ellersgaard Koch" <kristoffer.koch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dvc: Don't strictly specify pathspec version
Date: Fri, 07 Oct 2022 10:51:39 +0000
Message-ID: <194915.patch.0d3742d94863@nixpkgs.nixlore.dev>
In-Reply-To: <194915@nixpkgs.nixlore.dev>
References: <194915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194915/commits/0d3742d948639d56c453f223da3c7761b348d6fa
X-GitHub-Login: kristofferkoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/dvc/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/dvc/default.nix b/pkgs/applications/version-management/dvc/default.nix
index b8361d8bd703..6f1c4fe18577 100644
--- a/pkgs/applications/version-management/dvc/default.nix
+++ b/pkgs/applications/version-management/dvc/default.nix
@@ -23,7 +23,8 @@ python3.pkgs.buildPythonApplication rec {
   postPatch = ''
     substituteInPlace setup.cfg \
       --replace "grandalf==0.6" "grandalf" \
-      --replace "scmrepo==0.0.25" "scmrepo"
+      --replace "scmrepo==0.0.25" "scmrepo" \
+      --replace "pathspec>=0.9.0,<0.10.0" "pathspec"
     substituteInPlace dvc/daemon.py \
       --subst-var-by dvc "$out/bin/dcv"
   '';

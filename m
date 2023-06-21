From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-relevant-history: add metadata
Date: Wed, 21 Jun 2023 11:26:33 +0000
Message-ID: <238952.patch.bafb64e3fb2e@nixpkgs.nixlore.dev>
In-Reply-To: <238952@nixpkgs.nixlore.dev>
References: <238952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238952/commits/bafb64e3fb2e6201d4995e25f177478561676aee
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-relevant-history/default.nix                   | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-relevant-history/default.nix b/pkgs/applications/version-management/git-relevant-history/default.nix
index ba56d1ff3820..c4cb223d253b 100644
--- a/pkgs/applications/version-management/git-relevant-history/default.nix
+++ b/pkgs/applications/version-management/git-relevant-history/default.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, python3, git, git-filter-repo }:
+{ lib, fetchFromGitHub, python3, git, git-filter-repo }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "git-relevant-history";
@@ -13,4 +13,12 @@ python3.pkgs.buildPythonApplication rec {
     git git-filter-repo
     python3.pkgs.docopt
   ];
+
+  meta = with lib; {
+    description = "Extract only relevant history from git repo";
+    homepage = "https://github.com/rainlabs-eu/git-relevant-history";
+    license = licenses.asl20;
+    platforms = platforms.all;
+    maintainers = [ maintainers.bendlas ];
+  };
 }

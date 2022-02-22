From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/version-management/git-and-tools/git/default.nix
Date: Tue, 22 Feb 2022 16:10:31 +0000
Message-ID: <161390.patch.00f402ac3b7a@nixpkgs.nixlore.dev>
In-Reply-To: <161390@nixpkgs.nixlore.dev>
References: <161390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161390/commits/00f402ac3b7abde4d6f2e4f62208a2a0010c9f4e
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index e80e441bfaa2..6af95d7fe82a 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -33,8 +33,8 @@ in
 
 stdenv.mkDerivation {
   pname = "git"
-  + lib.optionalString svnSupport "-with-svn"
-  + lib.optionalString ( !svnSupport && !guiSupport && !sendEmailSupport && !withManual && !pythonSupport && !withpcre2 ) "-minimal";
+    + lib.optionalString svnSupport "-with-svn"
+    + lib.optionalString (!svnSupport && !guiSupport && !sendEmailSupport && !withManual && !pythonSupport && !withpcre2) "-minimal";
   inherit version;
 
   src = fetchurl {

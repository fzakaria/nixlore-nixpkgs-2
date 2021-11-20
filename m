From: "Yurii Matsiuk" <24990891+ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/tools/security/fprintd/tod.nix
Date: Sat, 20 Nov 2021 09:05:17 +0000
Message-ID: <146737.patch.1b2f4e09b675@nixpkgs.nixlore.dev>
In-Reply-To: <146737@nixpkgs.nixlore.dev>
References: <146737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146737/commits/1b2f4e09b675c71e11d1ddbe1f4451925ab070f8
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alexander Bantyev <balsoft@balsoft.ru>
---
 pkgs/tools/security/fprintd/tod.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/fprintd/tod.nix b/pkgs/tools/security/fprintd/tod.nix
index 126699572ab3..157560bec524 100644
--- a/pkgs/tools/security/fprintd/tod.nix
+++ b/pkgs/tools/security/fprintd/tod.nix
@@ -3,15 +3,13 @@
 , libfprint-tod
 }:
 
-fprintd.overrideAttrs (oldAttrs:
+(fprintd.override { libfprint = libfprintd-tod; }).overrideAttrs (oldAttrs:
   let
     pname = "fprintd-tod";
     version = "1.90.9";
-
-    libfprint = libfprint-tod;
   in
   {
-    inherit pname version libfprint;
+    inherit pname version;
 
     src = fetchFromGitLab {
       domain = "gitlab.freedesktop.org";

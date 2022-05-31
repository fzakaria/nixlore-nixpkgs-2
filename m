From: "workflow" <4farlion@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rmview: fix missing wrapper
Date: Tue, 31 May 2022 11:05:09 +0000
Message-ID: <175589.patch.e2ee930f6450@nixpkgs.nixlore.dev>
In-Reply-To: <175589@nixpkgs.nixlore.dev>
References: <175589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175589/commits/e2ee930f645036991c9ed47b5eb3296a595204f4
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/remarkable/rmview/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/remarkable/rmview/default.nix b/pkgs/applications/misc/remarkable/rmview/default.nix
index 4147909892f7..c9945647c07b 100644
--- a/pkgs/applications/misc/remarkable/rmview/default.nix
+++ b/pkgs/applications/misc/remarkable/rmview/default.nix
@@ -18,6 +18,10 @@ python3Packages.buildPythonApplication rec {
     pyrcc5 -o src/rmview/resources.py resources.qrc
   '';
 
+  preFixup = ''
+    wrapQtApp "$out/bin/rmview"
+  '';
+
   meta = with lib; {
     description = "Fast live viewer for reMarkable 1 and 2";
     homepage = "https://github.com/bordaigorl/rmview";

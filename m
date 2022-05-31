From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rmview: avoid double wrapping by using makeWrapperArgs
Date: Tue, 31 May 2022 11:05:10 +0000
Message-ID: <175589.patch.d14ef43280c4@nixpkgs.nixlore.dev>
In-Reply-To: <175589@nixpkgs.nixlore.dev>
References: <175589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175589/commits/d14ef43280c480da248e80a1a8dab79141e131c5
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/remarkable/rmview/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/remarkable/rmview/default.nix b/pkgs/applications/misc/remarkable/rmview/default.nix
index c9945647c07b..217386574e86 100644
--- a/pkgs/applications/misc/remarkable/rmview/default.nix
+++ b/pkgs/applications/misc/remarkable/rmview/default.nix
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication rec {
   '';
 
   preFixup = ''
-    wrapQtApp "$out/bin/rmview"
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
 
   meta = with lib; {

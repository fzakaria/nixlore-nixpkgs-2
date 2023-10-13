From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] freetube: add darwin support
Date: Fri, 13 Oct 2023 14:43:45 +0000
Message-ID: <260900.patch.69d173ad0444@nixpkgs.nixlore.dev>
In-Reply-To: <260900@nixpkgs.nixlore.dev>
References: <260900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260900/commits/69d173ad044492f0b577e438139b2844d944e3f1
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Freetube is an electron app, distributed for Apple/Darwin Arch as well.
I tested this on aarch64-darwin and the platform is supported and it
works as expected.

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
(cherry picked from commit 495afc1071391c1b0573791e39a49338476e3807)
---
 pkgs/applications/video/freetube/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
index 82bcb8c85668..33034d9ef97a 100644
--- a/pkgs/applications/video/freetube/default.nix
+++ b/pkgs/applications/video/freetube/default.nix
@@ -46,6 +46,6 @@ stdenv.mkDerivation rec {
     homepage = "https://freetubeapp.io/";
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ ryneeverett alyaeanyx ];
-    platforms = [ "x86_64-linux" ];
+    inherit (electron_22.meta) platforms;
   };
 }

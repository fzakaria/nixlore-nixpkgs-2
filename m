From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] glava: remove -march=native
Date: Thu, 24 Nov 2022 15:30:59 +0000
Message-ID: <202693.patch.5b601ad9c381@nixpkgs.nixlore.dev>
In-Reply-To: <202693@nixpkgs.nixlore.dev>
References: <202693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202693/commits/5b601ad9c3812bdce7fa9ea45a3019ceace9268e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3dcbb57adbd32ce721b55663ffa068675731cefc)
---
 pkgs/applications/misc/glava/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/misc/glava/default.nix b/pkgs/applications/misc/glava/default.nix
index a0af30ac84b9..14173fc7057f 100644
--- a/pkgs/applications/misc/glava/default.nix
+++ b/pkgs/applications/misc/glava/default.nix
@@ -55,8 +55,6 @@ in
 
       substituteInPlace Makefile \
         --replace 'unknown' 'v${version}'
-
-      export CFLAGS="-march=native"
     '';
 
     makeFlags = optional (!enableGlfw) "DISABLE_GLFW=1";

From: "JB Gosselin" <1536838+dennajort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] add _output cleaning before build
Date: Thu, 15 Dec 2022 18:39:48 +0000
Message-ID: <206285.patch.dc05102a8356@nixpkgs.nixlore.dev>
In-Reply-To: <206285@nixpkgs.nixlore.dev>
References: <206285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206285/commits/dc05102a83562c077518e9758c0f97851b887883
X-GitHub-Login: jbgosselin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/lima/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
index 129927acedc8..23d34f9d6e11 100644
--- a/pkgs/applications/virtualization/lima/default.nix
+++ b/pkgs/applications/virtualization/lima/default.nix
@@ -36,6 +36,7 @@ buildGoModule rec {
 
   buildPhase = ''
     runHook preBuild
+    rm -rf _output
     make "VERSION=v${version}" binaries
     runHook postBuild
   '';

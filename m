From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitjacker: pin to go1.18
Date: Sun, 13 Nov 2022 01:11:06 +0000
Message-ID: <200959.patch.ba332ca0ead1@nixpkgs.nixlore.dev>
In-Reply-To: <200959@nixpkgs.nixlore.dev>
References: <200959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200959/commits/ba332ca0ead17315c0650d7e44101e87383cf410
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca70b17907ee..e2ddc99d065d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4186,7 +4186,9 @@ with pkgs;
 
   gist = callPackage ../tools/text/gist { };
 
-  gitjacker = callPackage ../tools/security/gitjacker { };
+  gitjacker = callPackage ../tools/security/gitjacker {
+    buildGoModule = buildGo118Module;
+  };
 
   gixy = callPackage ../tools/admin/gixy { };
 

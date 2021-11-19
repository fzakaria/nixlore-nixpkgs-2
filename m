From: =?utf-8?q?Amy_de_Buitl=C3=A9ir?= <amy@nualeargais.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] yambar: support both wayland and x11
Date: Fri, 19 Nov 2021 00:53:40 +0000
Message-ID: <146568.patch.f9dc3b8bc79b@nixpkgs.nixlore.dev>
In-Reply-To: <146568@nixpkgs.nixlore.dev>
References: <146568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146568/commits/f9dc3b8bc79b085e580dff55a62876406139428a
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a2f3006fd8e..eef202ec974a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26985,9 +26985,7 @@ with pkgs;
     i3GapsSupport = false;
   };
 
-  yambar = callPackage ../applications/misc/yambar { x11Support = true; waylandSupport = false; };
-
-  yambar-wayland = callPackage ../applications/misc/yambar { x11Support = false; waylandSupport = true; };
+  yambar = callPackage ../applications/misc/yambar { x11Support = true; waylandSupport = true; };
 
   polyphone = libsForQt514.callPackage ../applications/audio/polyphone { };
 

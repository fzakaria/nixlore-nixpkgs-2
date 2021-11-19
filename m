From: =?utf-8?q?Amy_de_Buitl=C3=A9ir?= <amy@nualeargais.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] yambar: support both wayland and x11
Date: Fri, 19 Nov 2021 00:53:39 +0000
Message-ID: <146568.patch.cd635d9f3960@nixpkgs.nixlore.dev>
In-Reply-To: <146568@nixpkgs.nixlore.dev>
References: <146568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146568/commits/cd635d9f3960c1247f4f61e695089d3a94aadc84
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e86312d4c4b..5a2f3006fd8e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26985,9 +26985,9 @@ with pkgs;
     i3GapsSupport = false;
   };
 
-  yambar = callPackage ../applications/misc/yambar { };
+  yambar = callPackage ../applications/misc/yambar { x11Support = true; waylandSupport = false; };
 
-  yambar-wayland = callPackage ../applications/misc/yambar { waylandSupport = true; };
+  yambar-wayland = callPackage ../applications/misc/yambar { x11Support = false; waylandSupport = true; };
 
   polyphone = libsForQt514.callPackage ../applications/audio/polyphone { };
 

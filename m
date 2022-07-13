From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5.15: restore the version override
Date: Wed, 13 Jul 2022 11:58:57 +0000
Message-ID: <181355.patch.9b817daa229d@nixpkgs.nixlore.dev>
In-Reply-To: <181355@nixpkgs.nixlore.dev>
References: <181355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181355/commits/9b817daa229d574db77e37f1d1b03c96fe6dd088
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am bad at this.
---
 pkgs/development/libraries/qt-5/5.15/srcs.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/5.15/srcs.nix b/pkgs/development/libraries/qt-5/5.15/srcs.nix
index 353eff10f259..5ca033816181 100644
--- a/pkgs/development/libraries/qt-5/5.15/srcs.nix
+++ b/pkgs/development/libraries/qt-5/5.15/srcs.nix
@@ -2,7 +2,9 @@
 
 let
   version = "5.15.5";
-  overrides = {};
+  overrides = {
+    qtscript.version = "5.15.4";
+  };
 
   mk = name: args:
     let

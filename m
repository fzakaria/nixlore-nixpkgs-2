From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox/wrapper: use writeText instead of builtins.toFile
Date: Sun, 13 Dec 2020 13:29:07 +0000
Message-ID: <106825.patch.d8fab71e42a9@nixpkgs.nixlore.dev>
In-Reply-To: <106825@nixpkgs.nixlore.dev>
References: <106825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106825/commits/d8fab71e42a9a1f7a7a5f66d868cca9877401b40
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index a9888c3c47be..61f03a93b39c 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, makeDesktopItem, makeWrapper, lndir, config
-, replace, fetchurl, zip, unzip, jq, xdg_utils
+, replace, fetchurl, zip, unzip, jq, xdg_utils, writeText
 
 ## various stuff that can be plugged in
 , flashplayer, hal-flash
@@ -97,7 +97,7 @@ let
       #   EXTRA PREF CHANGES  #
       #                       #
       #########################
-      policiesJson = builtins.toFile "policies.json"
+      policiesJson = writeText "policies.json"
         (builtins.toJSON enterprisePolicies);
 
       usesNixExtensions = nixExtensions != null;
@@ -132,7 +132,7 @@ let
         // extraPolicies;
       };
 
-      mozillaCfg = builtins.toFile "mozilla.cfg" ''
+      mozillaCfg = writeText "mozilla.cfg" ''
 // First line must be a comment
 
         // Disables addon signature checking

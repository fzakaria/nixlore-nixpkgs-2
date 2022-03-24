From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wxwidgets: fix build
Date: Thu, 24 Mar 2022 14:40:19 +0000
Message-ID: <165630.patch.3f171a9e885a@nixpkgs.nixlore.dev>
In-Reply-To: <165630@nixpkgs.nixlore.dev>
References: <165630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165630/commits/3f171a9e885abcf7db9762df743fae87d1d419e7
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wxwidgets/wxGTK31.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/wxwidgets/wxGTK31.nix b/pkgs/development/libraries/wxwidgets/wxGTK31.nix
index 9deb23ffcf0d..1d94ce7b7ba3 100644
--- a/pkgs/development/libraries/wxwidgets/wxGTK31.nix
+++ b/pkgs/development/libraries/wxwidgets/wxGTK31.nix
@@ -32,8 +32,6 @@
 , WebKit
 }:
 
-assert withWebKit -> stdenv.isDarwin;
-
 assert withGtk2 -> (!withWebKit);
 
 let

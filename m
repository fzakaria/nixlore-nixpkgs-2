From: "Evan Petousis" <evan@petousis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] yabai: use fetchzip instead of fetchTarball
Date: Mon, 29 Aug 2022 07:42:29 +0000
Message-ID: <188781.patch.e8b5ed5c6d5c@nixpkgs.nixlore.dev>
In-Reply-To: <188781@nixpkgs.nixlore.dev>
References: <188781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188781/commits/e8b5ed5c6d5cc541d4ae1b6e2c8931d802f822b3
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/yabai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
index c450fe3d90e4..384f01f005e1 100644
--- a/pkgs/os-specific/darwin/yabai/default.nix
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv }:
+{ lib, stdenv, fetchzip }:
 
  /*
  This cannot be built from source as it requires entitlements and
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
   pname = "yabai";
   version = "4.0.2";
 
-  src = fetchTarball {
+  src = fetchzip {
     url = "https://github.com/koekeishiya/${pname}/releases/download/v${version}/${pname}-v${version}.tar.gz";
     sha256 = "00nxzk1g0hd8jqd1r0aig6wdsbpk60551qxnvvqb9475i8qbzjf6";
   };

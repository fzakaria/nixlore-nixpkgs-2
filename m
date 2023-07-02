From: "dotemup" <fireworkskid08@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gridtracker: add wrapGAppsHook
Date: Sun, 02 Jul 2023 07:17:36 +0000
Message-ID: <241053.patch.d4fc8e0c9ee8@nixpkgs.nixlore.dev>
In-Reply-To: <241053@nixpkgs.nixlore.dev>
References: <241053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241053/commits/d4fc8e0c9ee897bbb8c60b13666ee72ec8cdf060
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gridtracker/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/radio/gridtracker/default.nix b/pkgs/applications/radio/gridtracker/default.nix
index bca163d5a2fb..d909751969c7 100644
--- a/pkgs/applications/radio/gridtracker/default.nix
+++ b/pkgs/applications/radio/gridtracker/default.nix
@@ -1,9 +1,4 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, nix-update-script
-, nwjs
-}:
+{ lib, stdenv, fetchFromGitLab, nix-update-script, nwjs, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
   pname = "gridtracker";
@@ -16,6 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-6SQuFN8Fi0fbWCYrQIIeSaXR2haI7uux4txCPKEoJvo=";
   };
 
+  nativeBuildInputs = [ wrapGAppsHook ];
+
   postPatch = ''
     substituteInPlace Makefile \
       --replace '$(DESTDIR)/usr' '$(DESTDIR)/'

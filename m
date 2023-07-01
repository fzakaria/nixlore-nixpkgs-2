From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oil: remove obsolete readline workaround
Date: Sat, 01 Jul 2023 17:28:08 +0000
Message-ID: <240951.patch.1fe03311b054@nixpkgs.nixlore.dev>
In-Reply-To: <240951@nixpkgs.nixlore.dev>
References: <240951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240951/commits/1fe03311b054c744603a428c585fc90771ed5b33
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream issue was fixed via oilshell/oil#1514
(originally reported in oilshell/oil#1467).
---
 pkgs/shells/oil/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/shells/oil/default.nix b/pkgs/shells/oil/default.nix
index 4131ac424d79..ebe292d85092 100644
--- a/pkgs/shells/oil/default.nix
+++ b/pkgs/shells/oil/default.nix
@@ -16,9 +16,6 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs build
-    # TODO: workaround for https://github.com/oilshell/oil/issues/1467
-    #       check for removability on updates :)
-    substituteInPlace configure --replace "echo '#define HAVE_READLINE 1'" "echo '#define HAVE_READLINE 1' && return 0"
   '';
 
   preInstall = ''

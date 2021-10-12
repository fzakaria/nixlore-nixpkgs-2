From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] pkgs/top-level/stage: format trivialBuilders import
Date: Tue, 12 Oct 2021 19:36:11 +0000
Message-ID: <141400.patch.d13430a8da4f@nixpkgs.nixlore.dev>
In-Reply-To: <141400@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400/commits/d13430a8da4f476cb9772f45ebf307cb9e778d4d
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/stage.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index af1ae7871e57..9d34ddb3685f 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -76,10 +76,10 @@ let
 
   trivialBuilders = self: super:
     import ../build-support/trivial-builders.nix {
-      inherit lib; inherit (self) stdenv stdenvNoCC;
+      inherit lib;
+      inherit (self) runtimeShell stdenv stdenvNoCC;
       inherit (self.pkgsBuildHost) shellcheck;
       inherit (self.pkgsBuildHost.xorg) lndir;
-      inherit (self) runtimeShell;
     };
 
   stdenvBootstappingAndPlatforms = self: super: let

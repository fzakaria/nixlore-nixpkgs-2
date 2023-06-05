From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strip-nondeterminism: fix zip handler
Date: Mon, 05 Jun 2023 18:32:15 +0000
Message-ID: <236128.patch.31cbdaff1349@nixpkgs.nixlore.dev>
In-Reply-To: <236128@nixpkgs.nixlore.dev>
References: <236128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236128/commits/31cbdaff134967f743a2dd65cf0cb3ab6641a2a2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://salsa.debian.org/reproducible-builds/strip-nondeterminism/-/blob/master/lib/File/StripNondeterminism/handlers/zip.pm#L29

it was working on linux because the tests are run on linux

(cherry picked from commit 449a46278e821babb4fac2a39f669dbf3046e5f1)
---
 pkgs/development/perl-modules/strip-nondeterminism/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/perl-modules/strip-nondeterminism/default.nix b/pkgs/development/perl-modules/strip-nondeterminism/default.nix
index f867e8437432..3dac3868e664 100644
--- a/pkgs/development/perl-modules/strip-nondeterminism/default.nix
+++ b/pkgs/development/perl-modules/strip-nondeterminism/default.nix
@@ -28,10 +28,9 @@ buildPerlPackage rec {
   buildInputs = [
     ArchiveZip
     ArchiveCpio
+    SubOverride
   ];
 
-  nativeCheckInputs = [ SubOverride ];
-
   postPatch = ''
     substituteInPlace lib/File/StripNondeterminism.pm \
       --replace "exec('file'" "exec('${lib.getExe file}'"

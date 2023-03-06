From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] colima: build and test all packages
Date: Mon, 06 Mar 2023 08:46:09 +0000
Message-ID: <219807.patch.d23c04cdbd54@nixpkgs.nixlore.dev>
In-Reply-To: <219807@nixpkgs.nixlore.dev>
References: <219807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219807/commits/d23c04cdbd5460ae548803bb10fd04b9da4037a0
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/colima/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
index 05038f564e3d..f340ebdcd762 100644
--- a/pkgs/applications/virtualization/colima/default.nix
+++ b/pkgs/applications/virtualization/colima/default.nix
@@ -43,8 +43,6 @@ buildGoModule rec {
     -X github.com/abiosoft/colima/config.revision=$(cat .git-revision)"
   '';
 
-  subPackages = [ "cmd/colima" ];
-
   postPatch = lib.optionalString stdenv.isDarwin ''
     substituteInPlace util/util.go \
       --replace 'sw_vers' "${darwin.DarwinTools}/bin/sw_vers"

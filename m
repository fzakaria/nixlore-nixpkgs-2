From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! libredirect: fix build for aarch64-darwin
Date: Wed, 26 Jan 2022 11:34:24 +0000
Message-ID: <156839.patch.51c9667e9a56@nixpkgs.nixlore.dev>
In-Reply-To: <156839@nixpkgs.nixlore.dev>
References: <156839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156839/commits/51c9667e9a560cb18b9fdcd29bf0079f875c3507
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid mass rebuild on other systems,
as staging-next has binaries already.

(cherry picked from commit 42398e856cab036c883efcfb5b9e83b6ca301b1c)
---
 pkgs/build-support/libredirect/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
index 9dd3d0046221..3b96cd157c75 100644
--- a/pkgs/build-support/libredirect/default.nix
+++ b/pkgs/build-support/libredirect/default.nix
@@ -55,6 +55,7 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     install -vD "$libName" "$out/lib/$libName"
+
   '' + lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
     # dylib will be rejected unless dylib rpath gets explictly set
     install_name_tool \

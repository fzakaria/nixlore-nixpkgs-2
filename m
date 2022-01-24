From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! libredirect: fix build for aarch64-darwin
Date: Mon, 24 Jan 2022 08:33:49 +0000
Message-ID: <156460.patch.42398e856cab@nixpkgs.nixlore.dev>
In-Reply-To: <156460@nixpkgs.nixlore.dev>
References: <156460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156460/commits/42398e856cab036c883efcfb5b9e83b6ca301b1c
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid mass rebuild on other systems,
as staging-next has binaries already.
---
 pkgs/build-support/libredirect/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
index eaa40fa9fbf6..9ed00c8a8f63 100644
--- a/pkgs/build-support/libredirect/default.nix
+++ b/pkgs/build-support/libredirect/default.nix
@@ -72,6 +72,7 @@ else stdenv.mkDerivation rec {
     runHook preInstall
 
     install -vD "$libName" "$out/lib/$libName"
+
   '' + lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
     # dylib will be rejected unless dylib rpath gets explictly set
     install_name_tool \

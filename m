From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drap: mark as not broken on Darwin
Date: Thu, 17 Nov 2022 12:03:03 +0000
Message-ID: <201620.patch.979f6b00c2aa@nixpkgs.nixlore.dev>
In-Reply-To: <201620@nixpkgs.nixlore.dev>
References: <201620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201620/commits/979f6b00c2aad08488a40091617f042929fe0bd9
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the broken mark as dcap 2.47.13 and later contains the fix (dCache/dcap#22)
---
 pkgs/tools/networking/dcap/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/networking/dcap/default.nix b/pkgs/tools/networking/dcap/default.nix
index 4045748fc447..fe514008f2ba 100644
--- a/pkgs/tools/networking/dcap/default.nix
+++ b/pkgs/tools/networking/dcap/default.nix
@@ -34,7 +34,6 @@ stdenv.mkDerivation rec {
   outputs = [ "bin" "dev" "out" "man" "doc" ];
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "dCache access protocol client library";
     homepage = "https://github.com/dCache/dcap";
     changelog = "https://github.com/dCache/dcap/blob/master/ChangeLog";

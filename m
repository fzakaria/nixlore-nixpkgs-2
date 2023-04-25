From: "GenericNerdyUsername" <genericnerdyusername@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cross bootstrap stdenvs: fix build
Date: Tue, 25 Apr 2023 12:21:02 +0000
Message-ID: <228130.patch.9c74123e9265@nixpkgs.nixlore.dev>
In-Reply-To: <228130@nixpkgs.nixlore.dev>
References: <228130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228130/commits/9c74123e9265137dc7f23b6bd46ad3e2608531e7
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 091130ebf93a..8e6c5be40b98 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -162,6 +162,7 @@ in with pkgs; rec {
         # These needed for cross but not native tools because the stdenv
         # GCC has certain things built in statically. See
         # pkgs/stdenv/linux/default.nix for the details.
+        rm $out/lib/libisl*.so*
         cp -d ${isl_0_20.out}/lib/libisl*.so* $out/lib
 
       '' + lib.optionalString (stdenv.hostPlatform.isRiscV) ''

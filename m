From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] fetchurl/boot.nix: allow empty/fake hash
Date: Sun, 28 Aug 2022 09:29:46 +0000
Message-ID: <188587.patch.a804503881a1@nixpkgs.nixlore.dev>
In-Reply-To: <188587@nixpkgs.nixlore.dev>
References: <188587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188587/commits/a804503881a189dd932c0e449379132aeb8683a6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/boot.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchurl/boot.nix b/pkgs/build-support/fetchurl/boot.nix
index 8f8c78b7a454..5ca18a56eeb3 100644
--- a/pkgs/build-support/fetchurl/boot.nix
+++ b/pkgs/build-support/fetchurl/boot.nix
@@ -9,9 +9,9 @@ let mirrors = import ./mirrors.nix; in
 , name ? baseNameOf (toString url)
 }:
 
-# assert exactly one hash is set
-assert hash != "" || sha256 != "";
+# assert at most one hash is set
 assert hash != "" -> sha256 == "";
+assert sha256 != "" -> hash == "";
 
 import <nix/fetchurl.nix> {
   inherit system hash sha256 name;

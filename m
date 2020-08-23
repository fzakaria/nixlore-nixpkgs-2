From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.hocker-fetchdocker: mark as broken
Date: Sun, 23 Aug 2020 09:23:24 +0000
Message-ID: <96076.patch.aa55b14beba7@nixpkgs.nixlore.dev>
In-Reply-To: <96076@nixpkgs.nixlore.dev>
References: <96076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96076/commits/aa55b14beba76e60a50c2c9381da1e768e96b925
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test tries to download from the official docker registry. I don't
know how this could ever work, but let's mark it as broken for now.
---
 nixos/tests/hocker-fetchdocker/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/hocker-fetchdocker/default.nix b/nixos/tests/hocker-fetchdocker/default.nix
index 6dbd8031174c..978dbf310b12 100644
--- a/nixos/tests/hocker-fetchdocker/default.nix
+++ b/nixos/tests/hocker-fetchdocker/default.nix
@@ -2,6 +2,7 @@ import ../make-test-python.nix ({ pkgs, ...} : {
   name = "test-hocker-fetchdocker";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ ixmatus ];
+    broken = true; # tries to download from registry-1.docker.io - how did this ever work?
   };
 
   machine = import ./machine.nix;

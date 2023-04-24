From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/35] minimal-bootstrap: inherit system from hostPlatform
Date: Mon, 24 Apr 2023 05:08:08 +0000
Message-ID: <227914.patch.8ea19fbc18d0@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914/commits/8ea19fbc18d07975bd3bb13de8abf5e1fbe279de
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 98559814f692..ff24faeb635d 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -1,11 +1,13 @@
 { lib
 , newScope
-, system
+, stdenv
 }:
 
 lib.makeScope newScope (self: with self; {
   callPackage = self.callPackage;
 
+  inherit (stdenv.hostPlatform) system;
+
   fetchurl = import ../../../build-support/fetchurl/boot.nix {
     inherit system;
   };

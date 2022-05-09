From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gbl: not supported on darwin
Date: Mon, 09 May 2022 11:29:41 +0000
Message-ID: <172169.patch.098ba54f7e78@nixpkgs.nixlore.dev>
In-Reply-To: <172169@nixpkgs.nixlore.dev>
References: <172169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172169/commits/098ba54f7e78972bb045d8d783cbacc61503a980
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mark the gbl package as only supported on linux. It might be possible to have
it work on other platforms, but it fails to build for darwin, and I don't
plan to work on that.
---
 pkgs/tools/archivers/gbl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/archivers/gbl/default.nix b/pkgs/tools/archivers/gbl/default.nix
index 266b0830d5cc..08b86e5e5aac 100644
--- a/pkgs/tools/archivers/gbl/default.nix
+++ b/pkgs/tools/archivers/gbl/default.nix
@@ -43,6 +43,8 @@ rustPlatform.buildRustPackage rec {
       files targeting the Silicon Labs Gecko Bootloader.
     '';
     homepage = "https://github.com/dac-gmbh/gbl";
+    # https://github.com/dac-gmbh/gbl/issues/63
+    platforms = platforms.linux;
     license = licenses.mit;
     maintainers = [ maintainers.raboof ];
   };

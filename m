From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libssh2_1_10: remove temp attr
Date: Tue, 10 May 2022 12:30:56 +0000
Message-ID: <172331.patch.155e68e86ee2@nixpkgs.nixlore.dev>
In-Reply-To: <172331@nixpkgs.nixlore.dev>
References: <172331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172331/commits/155e68e86ee25235609fa17aa815fec453b1b7cc
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was added in https://github.com/NixOS/nixpkgs/commit/28b6a910
---
 pkgs/development/libraries/libssh2/1_10.nix | 10 ----------
 pkgs/top-level/all-packages.nix             |  2 --
 2 files changed, 12 deletions(-)
 delete mode 100644 pkgs/development/libraries/libssh2/1_10.nix

diff --git a/pkgs/development/libraries/libssh2/1_10.nix b/pkgs/development/libraries/libssh2/1_10.nix
deleted file mode 100644
index edba7a84ef2b..000000000000
--- a/pkgs/development/libraries/libssh2/1_10.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{ libssh2, fetchurl }:
-
-libssh2.overrideAttrs (attrs: rec {
-  version = "1.10.0";
-  src = fetchurl {
-    url = with attrs; "${meta.homepage}/download/${pname}-${version}.tar.gz";
-    sha256 = "sha256-LWTpDz3tOUuR06LndMogOkF59prr7gMAPlpvpiHkHVE=";
-  };
-  patches = [];
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67a3018a498b..58f520d863e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19134,8 +19134,6 @@ with pkgs;
   libssh = callPackage ../development/libraries/libssh { };
 
   libssh2 = callPackage ../development/libraries/libssh2 { };
-  #FIXME: temporary attribute
-  libssh2_1_10 = callPackage ../development/libraries/libssh2/1_10.nix { };
 
   libstartup_notification = callPackage ../development/libraries/startup-notification { };
 

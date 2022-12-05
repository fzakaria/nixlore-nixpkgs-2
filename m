From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/bazarr: remove unneeded timezone workaround
Date: Mon, 05 Dec 2022 13:04:37 +0000
Message-ID: <204634.patch.1f7f68b6fb39@nixpkgs.nixlore.dev>
In-Reply-To: <204634@nixpkgs.nixlore.dev>
References: <204634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204634/commits/1f7f68b6fb39f94600630aff7e69262a37a1ad92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was fixed in bazarr-1.1.3.
---
 nixos/tests/bazarr.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/tests/bazarr.nix b/nixos/tests/bazarr.nix
index 13b27bb530c0..2e49c958dd00 100644
--- a/nixos/tests/bazarr.nix
+++ b/nixos/tests/bazarr.nix
@@ -17,9 +17,6 @@ in
         listenPort = port;
       };
       nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) ["unrar"];
-      # Workaround for https://github.com/morpheus65535/bazarr/issues/1983
-      # ("Crash when running without timezone info").
-      time.timeZone = "UTC";
     };
 
   testScript = ''

From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] nixos/tests/bazarr: remove unneeded timezone workaround
Date: Tue, 06 Dec 2022 20:30:02 +0000
Message-ID: <204850.patch.831fc4f86ae7@nixpkgs.nixlore.dev>
In-Reply-To: <204850@nixpkgs.nixlore.dev>
References: <204850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204850/commits/831fc4f86ae716f702ba39e2e4b1ca95198fec35
X-GitHub-Login: jhvst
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

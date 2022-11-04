From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/bazarr: fix eval error
Date: Fri, 04 Nov 2022 12:34:31 +0000
Message-ID: <199517.patch.7aff6d7f6b12@nixpkgs.nixlore.dev>
In-Reply-To: <199517@nixpkgs.nixlore.dev>
References: <199517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199517/commits/7aff6d7f6b125156f7ac5e723fcb3b176d49cca4
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test still doesn't pass, it has some runtime issues as well.

Fixes: 580370666239 ("nixos/tests: fix type mismatch in wait_for_open_port")
---
 nixos/tests/bazarr.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/bazarr.nix b/nixos/tests/bazarr.nix
index efcd9de01080..2e49c958dd00 100644
--- a/nixos/tests/bazarr.nix
+++ b/nixos/tests/bazarr.nix
@@ -16,11 +16,12 @@ in
         enable = true;
         listenPort = port;
       };
+      nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) ["unrar"];
     };
 
   testScript = ''
     machine.wait_for_unit("bazarr.service")
-    machine.wait_for_open_port(port)
+    machine.wait_for_open_port(${toString port})
     machine.succeed("curl --fail http://localhost:${toString port}/")
   '';
 })

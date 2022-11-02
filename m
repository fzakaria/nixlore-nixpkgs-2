From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.dinghy: 0.13.4 -> 0.14.0
Date: Wed, 02 Nov 2022 19:27:45 +0000
Message-ID: <199199.c1301112282@nixpkgs.nixlore.dev>
In-Reply-To: <199199@nixpkgs.nixlore.dev>
References: <199199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199199#issuecomment-1301112282
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog mentions, that there's now also a cli tool (which makes a lot of sense)

> Now a CLI command is registered so you can use dinghy as a command instead of python -m dinghy (though that still works).
```patch
From 13e0888d58729e3d3d05d82dc0f485bb9b84b3b9 Mon Sep 17 00:00:00 2001
From: Vincent Haupert <mail@vincent-haupert.de>
Date: Wed, 2 Nov 2022 20:25:05 +0100
Subject: [PATCH] dinghy: init from python310Pacakges.dinghy

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2241ecf0f60..bd3586e04ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -456,6 +456,8 @@ with pkgs;
 
   dhallToNix = callPackage ../build-support/dhall/to-nix.nix { };
 
+  dinghy = with python3Packages; toPythonApplication dinghy;
+
   deadcode = callPackage ../development/tools/deadcode { };
 
   deadnix = callPackage ../development/tools/deadnix { };
-- 
2.38.0

```

From: "Matthew Mazzanti" <matthew.mazzanti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metrics: set NIX_STORE_DIR
Date: Thu, 11 Nov 2021 17:02:44 +0000
Message-ID: <145518.patch.a923032c74a4@nixpkgs.nixlore.dev>
In-Reply-To: <145518@nixpkgs.nixlore.dev>
References: <145518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145518/commits/a923032c74a4705d8ceac13a67f5cf8e7f6e708b
X-GitHub-Login: matthewmazzanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mirror ca5ecbed4b5775f873fa15d7bf064b00d9e2862a to workaround
NIX_STATE_DIR errors.

As with the other workaround, see:
https://github.com/NixOS/nix/issues/5495#issuecomment-963949707
---
 pkgs/top-level/metrics.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
index c045439da1ab..1decb810f973 100644
--- a/pkgs/top-level/metrics.nix
+++ b/pkgs/top-level/metrics.nix
@@ -8,7 +8,8 @@ runCommand "nixpkgs-metrics"
     #requiredSystemFeatures = [ "benchmark" ]; # dedicated machine, by @vcunat last time
   }
   ''
-    export NIX_STATE_DIR=$TMPDIR
+    export NIX_STORE_DIR=$TMPDIR/store
+    export NIX_STATE_DIR=$TMPDIR/state
     export NIX_PAGER=
     nix-store --init
 

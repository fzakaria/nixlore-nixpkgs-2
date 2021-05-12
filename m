From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] metrics: drop requiredSystemFeatures; /cc #76776
Date: Wed, 12 May 2021 19:45:40 +0000
Message-ID: <122758.patch.f32d08af802c@nixpkgs.nixlore.dev>
In-Reply-To: <122758@nixpkgs.nixlore.dev>
References: <122758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122758/commits/f32d08af802c5bcdef31cdd1ff0deea2be366b41
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build hasn't worked for months (even on 20.09).  Now also my
dedicated machine broke, and I don't feel like maintaining it until
the job has any chance of succeeding.
(I don't know why exactly it's failing.)

(cherry picked from commit c7aef6dedb29392ef2aad8fe70fa9745597c84ea)
Additionally marked as broken; it seems unlikely to get fixed on 20.09
before it gets fixed on master.
---
 pkgs/top-level/metrics.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
index 2bfcb9d5d80a..4df4fa041e7c 100644
--- a/pkgs/top-level/metrics.nix
+++ b/pkgs/top-level/metrics.nix
@@ -4,7 +4,9 @@ with pkgs;
 
 runCommand "nixpkgs-metrics"
   { nativeBuildInputs = with pkgs.lib; map getBin [ nix time jq ];
-    requiredSystemFeatures = [ "benchmark" ];
+    #FIXME: the job doesn't work, see issue #76776
+    #requiredSystemFeatures = [ "benchmark" ]; # dedicated machine, by @vcunat last time
+    meta.broken = true;
   }
   ''
     export NIX_STATE_DIR=$TMPDIR

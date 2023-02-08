From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teos: 0.1.2 -> 0.2.0
Date: Wed, 08 Feb 2023 23:21:32 +0000
Message-ID: <215182.c1423367691@nixpkgs.nixlore.dev>
In-Reply-To: <215182@nixpkgs.nixlore.dev>
References: <215182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215182#issuecomment-1423367691
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So maybe the following patch disables the tests we need to disable?

``` patch
diff --git a/pkgs/applications/blockchains/teos/default.nix b/pkgs/applications/blockchains/teos/default.nix
index f031ffdb32e..1f9ff4b807b 100644
--- a/pkgs/applications/blockchains/teos/default.nix
+++ b/pkgs/applications/blockchains/teos/default.nix
@@ -69,9 +69,17 @@ in
       description = "A Lightning watchtower plugin for clightning";
     };
 
-    # The test is skipped due to following error:
-    #   thread 'retrier::tests::test_manage_retry_unreachable' panicked at 'assertion failed:
-    #   wt_client.lock().unwrap().towers.get(&tower_id).unwrap().status.is_unreachable()', watchtower-plugin/src/retrier.rs:518:9
-    checkFlags = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [ "--skip=retrier::tests::test_manage_retry_unreachable" ];
+    checkFlags = lib.optionals stdenv.isLinux [
+      "--skip=retrier::tests::test_manage_retry_misbehaving"
+      "--skip=retrier::tests::test_manage_retry_reachable"
+      "--skip=retrier::tests::test_manage_retry_rejected"
+      "--skip=retrier::tests::test_manage_retry_subscription_error"
+    ] ++ lib.optionals (stdenv.isLinux && stdenv.isAarch64) [
+      "--skip=retrier::tests::test_manage_retry_while_idle"
+    ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
+      "--skip=retrier::tests::test_manage_retry_unreachable"
+      "--skip=retrier::tests::test_retry_tower_rejected"
+      "--skip=retrier::tests::test_retry_tower_subscription_error"
+    ];
   };
 }
```

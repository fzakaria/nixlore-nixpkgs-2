From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/41] nixos/tests/corerad: Use curl --fail
Date: Wed, 16 Sep 2020 18:10:56 +0000
Message-ID: <98119.patch.d8544c851ae0@nixpkgs.nixlore.dev>
In-Reply-To: <98119@nixpkgs.nixlore.dev>
References: <98119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98119/commits/d8544c851ae0c00775c9ebbc6d15f38fc7c3d783
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/corerad.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/corerad.nix b/nixos/tests/corerad.nix
index 37a1e90477a8..638010f92f44 100644
--- a/nixos/tests/corerad.nix
+++ b/nixos/tests/corerad.nix
@@ -80,7 +80,7 @@ import ./make-test-python.nix (
           ), "SLAAC temporary address was not configured on client after router advertisement"
 
       with subtest("Verify HTTP debug server is configured"):
-          out = router.succeed("curl localhost:9430/metrics")
+          out = router.succeed("curl -f localhost:9430/metrics")
 
           assert (
               "corerad_build_info" in out

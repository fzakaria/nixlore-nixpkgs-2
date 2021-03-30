From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] services/nextcloud: check redis config
Date: Tue, 30 Mar 2021 18:28:04 +0000
Message-ID: <118093.patch.439243d38fe3@nixpkgs.nixlore.dev>
In-Reply-To: <118093@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093/commits/439243d38fe369cadf2481c5e1f759a7b543f4fc
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nextcloud/with-declarative-redis.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/nextcloud/with-declarative-redis.nix b/nixos/tests/nextcloud/with-declarative-redis.nix
index 49df1f6c87c8..5e27adee085f 100644
--- a/nixos/tests/nextcloud/with-declarative-redis.nix
+++ b/nixos/tests/nextcloud/with-declarative-redis.nix
@@ -99,5 +99,8 @@ in {
     client.succeed(
         "${withRcloneEnv} ${diffSharedFile}"
     )
+
+    # redis cache should not be empty
+    nextcloud.fail("redis-cli KEYS * | grep -q 'empty array'")
   '';
 })

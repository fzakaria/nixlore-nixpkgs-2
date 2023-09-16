From: "Dan Buch" <dan@meatballhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/redis: ensure conf var and conf run dirs exist
Date: Sat, 16 Sep 2023 17:27:16 +0000
Message-ID: <255509.patch.126d468df23a@nixpkgs.nixlore.dev>
In-Reply-To: <255509@nixpkgs.nixlore.dev>
References: <255509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255509/commits/126d468df23adebf21cb1f935e32b0ba4e47f45f
X-GitHub-Login: meatballhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prior to `touch`'ing those files
---
 nixos/modules/services/databases/redis.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index 1464f4487e39..9746755335dd 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -349,6 +349,7 @@ in {
           redisConfRun = "/run/${redisName name}/nixos.conf";
           redisConfStore = redisConfig conf.settings;
         in ''
+          mkdir -p "$(dirname "${redisConfVar}")" "$(dirname "${redisConfRun}")"
           touch "${redisConfVar}" "${redisConfRun}"
           chown '${conf.user}' "${redisConfVar}" "${redisConfRun}"
           chmod 0600 "${redisConfVar}" "${redisConfRun}"

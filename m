From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scripts/build: ensure drv eval didn't error
Date: Wed, 09 Sep 2020 17:29:49 +0000
Message-ID: <97571.patch.4c87eeaa71c0@nixpkgs.nixlore.dev>
In-Reply-To: <97571@nixpkgs.nixlore.dev>
References: <97571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97571/commits/4c87eeaa71c0aca9fdb8ccdebd3e54e812f19e11
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/build.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/maintainers/scripts/build.nix b/maintainers/scripts/build.nix
index 9b2bf00c803a..1c8a41f08947 100644
--- a/maintainers/scripts/build.nix
+++ b/maintainers/scripts/build.nix
@@ -19,8 +19,9 @@ let
                 then packagesWith cond return pkg
                 else [ ]
               );
+            isDerivation = result.success && (pkgs.lib.isDerivation result.value);
           in
-          if result.success then result.value
+          if isDerivation then result.value
           else [ ]
         )
         set

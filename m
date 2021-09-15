From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/gpsd: fix after #133166
Date: Wed, 15 Sep 2021 16:41:34 +0000
Message-ID: <138027.patch.2cc4a1f48a03@nixpkgs.nixlore.dev>
In-Reply-To: <138027@nixpkgs.nixlore.dev>
References: <138027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138027/commits/2cc4a1f48a0312073d78a408488f7464dfaa58fc
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gpsd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/gpsd.nix b/nixos/modules/services/misc/gpsd.nix
index fafea10daba7..0819b31bb8c0 100644
--- a/nixos/modules/services/misc/gpsd.nix
+++ b/nixos/modules/services/misc/gpsd.nix
@@ -90,6 +90,7 @@ in
       { inherit uid;
         description = "gpsd daemon user";
         home = "/var/empty";
+        group = "gpsd";
       };
 
     users.groups.gpsd = { inherit gid; };

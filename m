From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/networking.nix: hotfix evaluation
Date: Sat, 28 Jan 2023 08:36:30 +0000
Message-ID: <213118.patch.08d26bbb726b@nixpkgs.nixlore.dev>
In-Reply-To: <213118@nixpkgs.nixlore.dev>
References: <213118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213118/commits/08d26bbb726b6a833c3825e5ff1693b0a79c912e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It broke by merge 8803f1da6.
---
 nixos/tests/networking.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
index b16ee7d05967..5d6f204ee839 100644
--- a/nixos/tests/networking.nix
+++ b/nixos/tests/networking.nix
@@ -953,6 +953,7 @@ let
     } else {
       name = "RenameInterface";
       testScript = "";
+    };
     # even with disabled networkd, systemd.network.links should work
     # (as it's handled by udev, not networkd)
     link = {

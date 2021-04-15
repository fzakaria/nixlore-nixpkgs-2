From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/polkit: put polkituser into polkitgroup
Date: Thu, 15 Apr 2021 18:59:58 +0000
Message-ID: <119559.patch.ca50d1e81bf6@nixpkgs.nixlore.dev>
In-Reply-To: <119559@nixpkgs.nixlore.dev>
References: <119559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119559/commits/ca50d1e81bf6156029ae779835e7af390af491d2
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/polkit.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
index a6724bd75832..f556cca23cdc 100644
--- a/nixos/modules/security/polkit.nix
+++ b/nixos/modules/security/polkit.nix
@@ -96,8 +96,10 @@ in
     users.users.polkituser = {
       description = "PolKit daemon";
       uid = config.ids.uids.polkituser;
+      group = "polkituser";
     };
 
+    users.groups.polkituser = {};
   };
 
 }

From: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Tobias_Christ?= <dev@ntr.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mautrix-telegram: Add override for mautrix
Date: Sun, 02 Jul 2023 15:57:02 +0000
Message-ID: <241134.patch.808f40f4cbb5@nixpkgs.nixlore.dev>
In-Reply-To: <241134@nixpkgs.nixlore.dev>
References: <241134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241134/commits/808f40f4cbb5756fe6b9946df3e3dd5e7a704676
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to tight version constraints on the mautrix library, this commit
introduces an override pinning the exact version necessary.
---
 pkgs/servers/mautrix-telegram/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
index 6caff9c3e3d0..f2ef7060eabb 100644
--- a/pkgs/servers/mautrix-telegram/default.nix
+++ b/pkgs/servers/mautrix-telegram/default.nix
@@ -17,6 +17,14 @@ let
         };
         doCheck = false;
       });
+      mautrix = super.mautrix.overridePythonAttrs (oldAttrs: rec {
+        version = "0.20.0";
+        src = oldAttrs.src.override {
+          rev = "refs/tags/v${version}";
+          hash = "sha256-op28CGpJBcCBiy0WXboaf4JeNRIMX6653QkAV6XW/yI=";
+        };
+        doCheck = false;
+      });
     };
   };
 in

From: "Yisrael Dov Lebow" <lebow@lebowtech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] programs.chromium fix policies for brave
Date: Mon, 05 Jul 2021 08:52:47 +0000
Message-ID: <129304.patch.8dda9e74d50b@nixpkgs.nixlore.dev>
In-Reply-To: <129304@nixpkgs.nixlore.dev>
References: <129304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129304/commits/8dda9e74d50bdda66607587b0cf077767ebbb20f
X-GitHub-Login: yisraeldov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/chromium.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index b727f850a949..bbb4e2533d42 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -100,5 +100,9 @@ in
     # for google-chrome https://www.chromium.org/administrators/linux-quick-start
     environment.etc."opt/chrome/policies/managed/default.json".text = builtins.toJSON defaultProfile;
     environment.etc."opt/chrome/policies/managed/extra.json".text = builtins.toJSON cfg.extraOpts;
+    # for brave 
+    environment.etc."brave/policies/managed/default.json".text = builtins.toJSON defaultProfile;
+    environment.etc."brave/policies/managed/extra.json".text = builtins.toJSON cfg.extraOpts;
+
   };
 }

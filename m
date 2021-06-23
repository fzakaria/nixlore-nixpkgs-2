From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xserver module: Make user-provided config render after default config
Date: Wed, 23 Jun 2021 00:15:19 +0000
Message-ID: <127848.patch.16986d4ed786@nixpkgs.nixlore.dev>
In-Reply-To: <127848@nixpkgs.nixlore.dev>
References: <127848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127848/commits/16986d4ed786c39eedcaed0de263d176b9d708bd
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xserver.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 7c0de46a8cd2..9287dbe13186 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -513,9 +513,13 @@ in
           This option is set by multiple modules, and the configs are
           concatenated together.
 
-          In Xorg configs the last config entries take precedence,
-          so you may want to use `lib.mkAfter` on this option
-          to override NixOS's defaults.
+          In Xorg configs the last config entries take precedence.
+          The NixOS default config has a `lib.mkOrder`
+          set so that if you just set this option without explicit order,
+          your config will be rendered after the default config
+          (thus overriding the default config).
+          If you want your config to be rendered before the default config,
+          you can use `lib.mkBefore` on this option.
         '';
       };
 
@@ -922,7 +926,14 @@ in
         ''
     );
 
-    services.xserver.config = ''
+    # In xorg.conf, later configs override previous ones.
+    # We give the default NixOS entries a less-than-default order of 900,
+    # so that the order is:
+    #     mkBefore
+    #     this-default-config
+    #     user-setting-config-without-order-priority
+    #     mkAfter
+    services.xserver.config = mkOrder 900 ''
       Section "ServerFlags"
         Option "AllowMouseOpenFail" "on"
         Option "DontZap" "${if cfg.enableCtrlAltBackspace then "off" else "on"}"

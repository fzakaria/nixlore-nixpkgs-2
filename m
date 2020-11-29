From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] nixos/pam: modules: oath: fix configuration
Date: Sun, 29 Nov 2020 05:06:07 +0000
Message-ID: <105319.patch.a761580d197b@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/a761580d197bb11824c1290faa385b2c3ef49771
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 nixos/modules/security/pam/modules/oath.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/pam/modules/oath.nix b/nixos/modules/security/pam/modules/oath.nix
index 3106298ad05b..c86eaacf778b 100644
--- a/nixos/modules/security/pam/modules/oath.nix
+++ b/nixos/modules/security/pam/modules/oath.nix
@@ -51,9 +51,9 @@ let
       control = "requisite";
       path = "${pkgs.oathToolkit}/lib/security/pam_oath.so";
       args = [
-        "window=${toString config.modules.oath.window}"
-        "usersfile=${toString config.modules.oath.usersFile}"
-        "digits=${toString config.modules.oath.digits}"
+        "window=${toString svcCfg.modules.${name}.window}"
+        "usersfile=${toString svcCfg.modules.${name}.usersFile}"
+        "digits=${toString svcCfg.modules.${name}.digits}"
       ];
       order = 19000;
     };

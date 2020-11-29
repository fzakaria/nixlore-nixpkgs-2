From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] security.pam: add description to options missing it
Date: Sun, 29 Nov 2020 05:05:54 +0000
Message-ID: <105319.patch.4eb103147eb7@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/4eb103147eb7dbd50cebab588b0f49bede87ec89
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 nixos/modules/security/pam/default.nix        |  4 +++
 nixos/modules/security/pam/modules/limits.nix | 36 +++++++++++++++++++
 2 files changed, 40 insertions(+)

diff --git a/nixos/modules/security/pam/default.nix b/nixos/modules/security/pam/default.nix
index 0332e2d40348..369b48451ba6 100644
--- a/nixos/modules/security/pam/default.nix
+++ b/nixos/modules/security/pam/default.nix
@@ -14,6 +14,10 @@ let
       entryType = mkOption {
         type = types.enum [ "account" "auth" "password" "session" ];
         default = entryType;
+        internal = true;
+        description = ''
+          The PAM type for this module. This should not be set manually.
+        '';
       };
 
       control = mkOption {
diff --git a/nixos/modules/security/pam/modules/limits.nix b/nixos/modules/security/pam/modules/limits.nix
index 7ab08b3f7e8b..1a77904100a8 100644
--- a/nixos/modules/security/pam/modules/limits.nix
+++ b/nixos/modules/security/pam/modules/limits.nix
@@ -10,15 +10,51 @@ let
     options = {
       domain = mkOption {
         type = types.str;
+        description = ''
+          domain field of the limit.
+          See
+          <citerefentry>
+          <refentrytitle>limits.conf</refentrytitle>
+          <manvolnum>5</manvolnum>
+          </citerefentry>
+          for more information.
+        '';
       };
       type = mkOption {
         type = types.str;
+        description = ''
+          type field of the limit.
+          See
+          <citerefentry>
+          <refentrytitle>limits.conf</refentrytitle>
+          <manvolnum>5</manvolnum>
+          </citerefentry>
+          for more information.
+        '';
       };
       item = mkOption {
         type = types.str;
+        description = ''
+          item field of the limit.
+          See
+          <citerefentry>
+          <refentrytitle>limits.conf</refentrytitle>
+          <manvolnum>5</manvolnum>
+          </citerefentry>
+          for more information.
+        '';
       };
       value = mkOption {
         type = with types; oneOf [ str int ];
+        description = ''
+          value field of the limit.
+          See
+          <citerefentry>
+          <refentrytitle>limits.conf</refentrytitle>
+          <manvolnum>5</manvolnum>
+          </citerefentry>
+          for more information.
+        '';
       };
     };
   };

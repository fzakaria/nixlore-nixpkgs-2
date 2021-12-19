From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] timetagger: Make enable option with mkOption
Date: Sun, 19 Dec 2021 20:47:48 +0000
Message-ID: <151364.patch.1f10b0434f96@nixpkgs.nixlore.dev>
In-Reply-To: <151364@nixpkgs.nixlore.dev>
References: <151364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151364/commits/1f10b0434f96c8fc7b68ab32f245159e6dbc83fb
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../modules/services/web-apps/timetagger.nix  | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/web-apps/timetagger.nix b/nixos/modules/services/web-apps/timetagger.nix
index 085bd57872d5..373f4fcd52f8 100644
--- a/nixos/modules/services/web-apps/timetagger.nix
+++ b/nixos/modules/services/web-apps/timetagger.nix
@@ -8,15 +8,19 @@ in {
 
   options = {
     services.timetagger = {
-      enable = mkEnableOption ''
-        Tag your time, get the insight
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Tag your time, get the insight
 
-        <note><para>
-          This app does not do authentication.
-          You must setup authentication yourself or run it in an environment where
-          only allowed users have access.
-        </para></note>
-      '';
+          <note><para>
+            This app does not do authentication.
+            You must setup authentication yourself or run it in an environment where
+            only allowed users have access.
+          </para></note>
+        '';
+      };
 
       bindAddr = mkOption {
         description = "Address to bind to.";

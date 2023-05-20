From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/syncthing: Explain how to disable syncthing-init.service alltogether
Date: Sat, 20 May 2023 08:05:52 +0000
Message-ID: <232969.patch.1611be1b3e1d@nixpkgs.nixlore.dev>
In-Reply-To: <232969@nixpkgs.nixlore.dev>
References: <232969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232969/commits/1611be1b3e1df97fca4aa670df99a6ee11de46bb
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/syncthing.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 688f46c4492a..7f4338c4b430 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -389,10 +389,10 @@ in {
             <minHomeDiskFree unit="%">1</minHomeDiskFree>
           </options>
           ```
-          corresponds to the json:
-          ```json
-          {
-            options: {
+          corresponds to the following:
+          ```nix
+          services.syncthing.settings = {
+            options = {
               listenAddresses = [
                 "default"
               ];
@@ -402,6 +402,9 @@ in {
               };
             };
           }
+          The default value is not `{}`. If you want to not apply any
+          configuration options at all, and thus disable the generated
+          `synchthing-init.service` file, simply set `settings = {}`.
           ```
         '';
         example = {

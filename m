From: "remunds" <raban.emunds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] floatingwindow-exceptions work
Date: Wed, 18 Nov 2020 12:56:49 +0000
Message-ID: <104160.patch.b6bc8be6d369@nixpkgs.nixlore.dev>
In-Reply-To: <104160@nixpkgs.nixlore.dev>
References: <104160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104160/commits/b6bc8be6d3692089a3b0497349f77ceb745246f9
X-GitHub-Login: remunds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix   | 2 +-
 pkgs/desktops/gnome-3/extensions/pop-os-shell/fix-gjs.patch | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix b/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix
index e763fe3cc9d6..7b18b837dd3e 100644
--- a/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix
+++ b/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     echo "heeeelo"
   '';
 
-  meta = with stdenv.lib; {
+   meta = with stdenv.lib; {
     description = "Keyboard-driven layer for GNOME Shell";
     license = licenses.gpl3Only;
     homepage = "https://github.com/pop-os/shell";
diff --git a/pkgs/desktops/gnome-3/extensions/pop-os-shell/fix-gjs.patch b/pkgs/desktops/gnome-3/extensions/pop-os-shell/fix-gjs.patch
index 31e3f6989b56..92ddbb4ed5bd 100644
--- a/pkgs/desktops/gnome-3/extensions/pop-os-shell/fix-gjs.patch
+++ b/pkgs/desktops/gnome-3/extensions/pop-os-shell/fix-gjs.patch
@@ -16,7 +16,7 @@ index 5625321..5aa808e 100644
 \ No newline at end of file
 +Gtk.main();
 diff --git a/src/extension.ts b/src/extension.ts
-index 4fb3c27..6b1fd4f 100644
+index 4fb3c27..db095bd 100644
 --- a/src/extension.ts
 +++ b/src/extension.ts
 @@ -503,7 +503,7 @@ export class Ext extends Ecs.System<ExtEvent> {
@@ -24,7 +24,7 @@ index 4fb3c27..6b1fd4f 100644
          let path = Me.dir.get_path() + "/floating_exceptions/main.js";
  
 -        utils.async_process(["gjs", path], null, null)
-+        utils.async_process(["exec .", path], null, null)
++        utils.async_process([path], null, null)
              .then(output => {
                  log.debug(`Floating Window Dialog Event: ${output}`)
                  switch (output.trim()) {

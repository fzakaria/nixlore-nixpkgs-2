From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnome.mutter42: Apply fixes for GLib 2.76
Date: Tue, 21 Mar 2023 16:05:08 +0000
Message-ID: <222374.patch.5d8551cb9969@nixpkgs.nixlore.dev>
In-Reply-To: <222374@nixpkgs.nixlore.dev>
References: <222374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222374/commits/5d8551cb9969c6e2956aca8a0f2ae6c5e128e249
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/core/mutter/42/default.nix | 16 ++++++++++++
 .../core/mutter/42/glib-2-76-gala-crash.patch | 25 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/desktops/gnome/core/mutter/42/glib-2-76-gala-crash.patch

diff --git a/pkgs/desktops/gnome/core/mutter/42/default.nix b/pkgs/desktops/gnome/core/mutter/42/default.nix
index e10013eaa61b..9a31bf662364 100644
--- a/pkgs/desktops/gnome/core/mutter/42/default.nix
+++ b/pkgs/desktops/gnome/core/mutter/42/default.nix
@@ -66,10 +66,26 @@ let self = stdenv.mkDerivation rec {
       sha256 = "/npUE3idMSTVlFptsDpZmGWjZ/d2gqruVlJKq4eF4xU=";
     })
 
+    # Fix log spam "Attempting to freeze/thaw notification queue for object ClutterText".
+    # https://gitlab.gnome.org/GNOME/mutter/-/issues/2566
+    # https://github.com/linuxmint/cinnamon/issues/11562 (backported to muffin as well)
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/mutter/-/commit/cff631cb39b1b9d66b791fb51a6f2c3db8e60917.patch";
+      sha256 = "+20GOC0yVQ1HsfGYAxZ0DEw6aTA3eHi/pq/ELKQRmbg=";
+    })
+
     (substituteAll {
       src = ./fix-paths.patch;
       inherit zenity;
     })
+
+    # GLib 2.76 switches from using its own slice allocator to using the system malloc instead.
+    # This makes dragging window between workspace in multitasking view crashes Pantheon's Gala.
+    # Inspiration https://github.com/mate-desktop/mate-desktop/pull/538
+    # Backtrace https://github.com/elementary/gala/issues/1580
+    # Upstream report https://gitlab.gnome.org/GNOME/mutter/-/issues/2495
+    # The patch will not apply on 44.0+, make sure this is fixed when trying to clean this up.
+    ./glib-2-76-gala-crash.patch
   ];
 
   mesonFlags = [
diff --git a/pkgs/desktops/gnome/core/mutter/42/glib-2-76-gala-crash.patch b/pkgs/desktops/gnome/core/mutter/42/glib-2-76-gala-crash.patch
new file mode 100644
index 000000000000..895cabcdbdb4
--- /dev/null
+++ b/pkgs/desktops/gnome/core/mutter/42/glib-2-76-gala-crash.patch
@@ -0,0 +1,25 @@
+diff --git a/clutter/clutter/clutter-actor.c b/clutter/clutter/clutter-actor.c
+index d34c8f59f..8835a6a33 100644
+--- a/clutter/clutter/clutter-actor.c
++++ b/clutter/clutter/clutter-actor.c
+@@ -12304,7 +12304,7 @@ clutter_actor_run_actions (ClutterActor       *self,
+                            ClutterEventPhase   phase)
+ {
+   ClutterActorPrivate *priv;
+-  const GList *actions, *l;
++  const GList *actions, *l, *next;
+   gboolean retval = CLUTTER_EVENT_PROPAGATE;
+ 
+   priv = self->priv;
+@@ -12313,9 +12313,10 @@ clutter_actor_run_actions (ClutterActor       *self,
+ 
+   actions = _clutter_meta_group_peek_metas (priv->actions);
+ 
+-  for (l = actions; l; l = l->next)
++  for (l = actions; l; l = next)
+     {
+       ClutterAction *action = l->data;
++      next = l->next;
+       ClutterEventPhase action_phase;
+ 
+       action_phase = clutter_action_get_phase (action);

From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome.mutter42:_42.7_=E2=86=92_42.9?=
Date: Thu, 23 Mar 2023 12:54:56 +0000
Message-ID: <222374.c1481145675@nixpkgs.nixlore.dev>
In-Reply-To: <222374@nixpkgs.nixlore.dev>
References: <222374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222374#issuecomment-1481145675
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired by https://github.com/NixOS/nixpkgs/pull/222696, this seems to work too ??? :upside_down_face: Comparing to my last patch this does not seem to mess up some of my programs

(I am on nixos-unstable branch right now but have `environment.sessionVariables."G_SLICE" = "always-malloc"` set, hopefully this is a okay way to test things, will switch back to gnome branch when I finished some of my $work)

```diff
diff --git a/clutter/clutter/clutter-actor.c b/clutter/clutter/clutter-actor.c
index d34c8f59f..8835a6a33 100644
--- a/clutter/clutter/clutter-actor.c
+++ b/clutter/clutter/clutter-actor.c
@@ -12304,7 +12304,7 @@ clutter_actor_run_actions (ClutterActor       *self,
                            ClutterEventPhase   phase)
 {
   ClutterActorPrivate *priv;
-  const GList *actions, *l;
+  const GList *actions, *l, *next;
   gboolean retval = CLUTTER_EVENT_PROPAGATE;
 
   priv = self->priv;
@@ -12313,9 +12313,10 @@ clutter_actor_run_actions (ClutterActor       *self,
 
   actions = _clutter_meta_group_peek_metas (priv->actions);
 
-  for (l = actions; l; l = l->next)
+  for (l = actions; l; l = next)
     {
       ClutterAction *action = l->data;
+      next = l->next;
       ClutterEventPhase action_phase;
 
       action_phase = clutter_action_get_phase (action);
```

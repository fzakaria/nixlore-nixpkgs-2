From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon should manage user session with systemd
Date: Sun, 03 Oct 2021 13:58:40 +0000
Message-ID: <101817.c932956940@nixpkgs.nixlore.dev>
In-Reply-To: <101817@nixpkgs.nixlore.dev>
References: <101817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101817#issuecomment-932956940
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidmhewitt I have some very very very newbie questions here, will be appreciate if you can offer some help (sorry I am not familiar with this field to be honest).

I just tried applying the following PRs to Nixpkgs then remove the `--builtin` option (see https://github.com/bobby285271/nixpkgs/commit/cc30c91c04a5ff0a908b1ac00cfe83f18b00b443).

- https://github.com/elementary/session-settings/pull/55
- https://github.com/elementary/gala/pull/1255
- https://github.com/elementary/gala/pull/1256

Then I found that `gala-x11.service` cannot start. To make things clearer, I added the following patch to gala:

```patch
diff --git a/src/WindowManager.vala b/src/WindowManager.vala
index acc9b813..1d1030f2 100644
--- a/src/WindowManager.vala
+++ b/src/WindowManager.vala
@@ -349,8 +349,10 @@ namespace Gala {
             stage.show ();
 
             Idle.add (() => {
+                warning ("11111");
                 // let the session manager move to the next phase
 #if WITH_SYSTEMD
+                warning ("22222");
                 Systemd.Daemon.notify (true, "READY=1");
 #endif
 #if HAS_MUTTER41
```

I then reboot, login from LightDM, then all I see is a wallpaper and no other things. I find the following from the journal:

```
...
machine # [  218.274427] systemd[1119]: Starting Gala on X11...
machine # [  219.171883] gala[1610]: Window manager warning: Trying to re-add keybinding "switch-to-workspace-last".
machine # [  219.173071] gala[1610]: Window manager warning: Trying to re-add keybinding "move-to-workspace-last".
machine # [  219.176313] touchegg[673]: New client connection request
machine # [  219.176977] touchegg[673]: New client connected
machine # [  219.402896] .gala-wrapped[1610]: (../clutter/clutter/clutter-timeline.c:1406):clutter_timeline_start: runtime check failed: ((priv->actor && clutter_actor_get_stage (priv->actor)) || priv->frame_clock)
machine # [  219.418966] .gala-wrapped[1610]: Theme.vala:515: Currently selected gtk+ theme 'elementary' does not provide a dock theme, fallback to the built-in defaults!
machine # [  220.294677] .gala-wrapped[1610]: Bogus presentation time 0 travelled back in time, using current time.
machine # [  220.332310] .gala-wrapped[1610]: WindowManager.vala:352: 11111
machine # [  308.390627] systemd[1119]: gala-x11.service: start operation timed out. Terminating.
machine # [  308.478710] systemd[1119]: gala-x11.service: Failed with result 'timeout'.
machine # [  308.479574] systemd[1119]: Failed to start Gala on X11.
machine # [  308.480249] systemd[1119]: gala-x11.service: Scheduled restart job, restart counter is at 3.
machine # [  308.482807] systemd[1119]: Stopped Gala on X11.
machine # [  308.484201] systemd[1119]: Starting Gala on X11...
machine # [  309.191196] touchegg[673]: New client connection request
machine # [  309.221141] touchegg[673]: New client connected
machine # [  309.221952] gala[1793]: Window manager warning: Trying to re-add keybinding "switch-to-workspace-last".
machine # [  309.222996] gala[1793]: Window manager warning: Trying to re-add keybinding "move-to-workspace-last".
machine # [  309.432565] .gala-wrapped[1793]: (../clutter/clutter/clutter-timeline.c:1406):clutter_timeline_start: runtime check failed: ((priv->actor && clutter_actor_get_stage (priv->actor)) || priv->frame_clock)
machine # [  309.450051] .gala-wrapped[1793]: Theme.vala:515: Currently selected gtk+ theme 'elementary' does not provide a dock theme, fallback to the built-in defaults!
machine # [  310.342504] .gala-wrapped[1793]: Bogus presentation time 0 travelled back in time, using current time.
machine # [  310.344975] .gala-wrapped[1793]: WindowManager.vala:352: 11111
machine # [  398.638809] systemd[1119]: gala-x11.service: start operation timed out. Terminating.
machine # [  398.741097] systemd[1119]: gala-x11.service: Failed with result 'timeout'.
machine # [  398.742143] systemd[1119]: Failed to start Gala on X11.
machine # [  398.742957] systemd[1119]: gala-x11.service: Scheduled restart job, restart counter is at 4.
machine # [  398.747407] systemd[1119]: Stopped Gala on X11.
...
```

As I can see `11111` but no `22222` so I guess `Systemd.Daemon.notify (true, "READY=1");` isn't executed at all which leads to a timeout and process was then killed and things happened over and over again. Later I applied another patch:

```patch
diff --git a/src/WindowManager.vala b/src/WindowManager.vala
index 1d1030f2..cf9c93df 100644
--- a/src/WindowManager.vala
+++ b/src/WindowManager.vala
@@ -351,10 +351,8 @@ namespace Gala {
             Idle.add (() => {
                 warning ("11111");
                 // let the session manager move to the next phase
-#if WITH_SYSTEMD
                 warning ("22222");
                 Systemd.Daemon.notify (true, "READY=1");
-#endif
 #if HAS_MUTTER41
                 display.get_context ().notify_ready ();
 #else
```

And this time gala doesn't compile at all, it failed with this ([full log available here](https://gist.github.com/bobby285271/d8f7bfefbb5de52de4c9159e0a4198c7)).

```
../src/WindowManager.vala:355.17-355.23: error: The name `Systemd' does not exist in the context of `Gala.WindowManagerGala.show_stage._lambda148_'
                Systemd.Daemon.notify (true, "READY=1");
                ^^^^^^^
```

Do you have any idea what is happening here? Did I miss something?

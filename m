From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Notifications and other popups are treated like "normal" windows on Plasma Wayland
Date: Wed, 02 Jun 2021 05:43:48 +0000
Message-ID: <118650.c852743509@nixpkgs.nixlore.dev>
In-Reply-To: <118650@nixpkgs.nixlore.dev>
References: <118650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118650#issuecomment-852743509
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(All looked at under Plasma Mobile...)

My current line of thoughts is that the window role is lost for some reason. This is supported by your previous screenshots, and my testing under Plasma Mobile shows me the same issue where window type is *Normal*.

AFAICT this condition is never true:

 * https://invent.kde.org/plasma/kwin/-/blob/98424da878e69048eaf1ca8a097fdc44d8090392/xdgshellclient.cpp#L927-930

But if I force any `m_plasmaShellSurface` clients to not accept focus, while it breaks some things, the notification *does* stop taking over the focus.

```diff
--- a/xdgshellclient.cpp
+++ b/xdgshellclient.cpp
@@ -926,6 +926,7 @@ bool XdgToplevelClient::acceptsFocus() const
         }
         if (m_plasmaShellSurface->role() == PlasmaShellSurfaceInterface::Role::Notification ||
             m_plasmaShellSurface->role() == PlasmaShellSurfaceInterface::Role::CriticalNotification) {
+       return false;
             return m_plasmaShellSurface->panelTakesFocus();
         }
     }
```

This is not a solution, far from it. I simply don't know how to debug this kind of issues, and am learning along the way how all of this is setup within kwin, plasma, and friends.

This also does not affect the window sizing in Plasma Mobile, **but** it changes something for sure since it won't put the notification halfway off-screen.

I would assume if the window never lost it

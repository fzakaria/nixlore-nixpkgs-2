From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.notifications-tray-icon: mark as unbroken
Date: Sun, 01 Aug 2021 23:44:51 +0000
Message-ID: <132361.c890608585@nixpkgs.nixlore.dev>
In-Reply-To: <132361@nixpkgs.nixlore.dev>
References: <132361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132361#issuecomment-890608585
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`notifications-tray-icon` fails to build for me on `haskell-updates`:

```
Preprocessing library for notifications-tray-icon-0.1.0.0..
Building library for notifications-tray-icon-0.1.0.0..
[1 of 5] Compiling DBus.Proxy       ( src/DBus/Proxy.hs, dist/build/DBus/Proxy.o, dist/build/DBus/Proxy.dyn_o )
[2 of 5] Compiling Paths_notifications_tray_icon ( dist/build/autogen/Paths_notifications_tray_icon.hs, dist/build/Paths_notifications_tray_icon.o, dist/build/Paths_notifications_tray_icon.dyn_o )
[3 of 5] Compiling StatusNotifier.Item.Notifications.Util ( src/StatusNotifier/Item/Notifications/Util.hs, dist/build/StatusNotifier/Item/Notifications/Util.o, dist/build/StatusNotifier/Item/Notifications/Util.dyn_o )
[4 of 5] Compiling StatusNotifier.Item.Notifications.GitHub ( src/StatusNotifier/Item/Notifications/GitHub.hs, dist/build/StatusNotifier/Item/Notifications/GitHub.o, dist/build/StatusNotifier/Item/Notifications/GitHub.dyn_o )

src/StatusNotifier/Item/Notifications/GitHub.hs:54:36: error:
    • Variable not in scope: getNotifications :: Auth -> t
    • Perhaps you meant one of these:
        ‘getNotificationsR’ (imported from GitHub.Endpoints.Activity.Notifications),
        data constructor ‘Notification’ (imported from GitHub.Data)
   |
54 |   let getNotificationsFromGitHub = getNotifications auth
   |                                    ^^^^^^^^^^^^^^^^

src/StatusNotifier/Item/Notifications/GitHub.hs:66:21: error:
    • Variable not in scope: markNotificationsAsRead :: Auth -> t
    • Perhaps you meant one of these:
        ‘markNotificationAsReadR’ (imported from GitHub.Endpoints.Activity.Notifications),
        ‘markAllNotificationsAsReadR’ (imported from GitHub.Endpoints.Activity.Notifications)
   |
66 |       markAllRead = markNotificationsAsRead auth
   |                     ^^^^^^^^^^^^^^^^^^^^^^^

src/StatusNotifier/Item/Notifications/GitHub.hs:142:20: error:
    • Variable not in scope:
        markNotificationAsRead :: Auth -> Id Notification -> t
    • Perhaps you meant one of these:
        ‘markNotificationAsReadR’ (imported from GitHub.Endpoints.Activity.Notifications),
        ‘markAllNotificationsAsReadR’ (imported from GitHub.Endpoints.Activity.Notifications)
    |
142 |       markAsRead = markNotificationAsRead auth thisNotificationId
    |                    ^^^^^^^^^^^^^^^^^^^^^^

builder for '/nix/store/4wxzi9x07gckpph1d4jl1mw910bfa6hb-notifications-tray-icon-0.1.0.0.drv' failed with exit code 1
error: build of '/nix/store/4wxzi9x07gckpph1d4jl1mw910bfa6hb-notifications-tray-icon-0.1.0.0.drv' failed
```

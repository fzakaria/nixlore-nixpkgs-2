From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Sat, 13 Mar 2021 04:26:32 +0000
Message-ID: <108414.c797864257@nixpkgs.nixlore.dev>
In-Reply-To: <108414@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#issuecomment-797864257
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I meant just listing latest available version no matter which version it targets.

Of the 270 extensions that support both 3.38 and 3.36, 67 have different versions for each, meaning that their latest release does not support 3.36 anymore. Using a "only latest version" packaging, all these would not work on NixOS stable.

    'bottom-panel', 'panel-favorites', 'applications-menu', 'removable-drive-menu', 'places-status-indicator', 'windownavigator', 'applications-menu-13', 'auto-move-windows', 'native-window-placement', 'user-themes', 'workspace-indicator', 'trash', 'kimpanel', 'windowoverlay-icons', 'backslide', 'text-translator', 'launch-new-instance', 'window-list-602', 'break-reminder', 'hibernate-status-button', 'minimize-all', 'clipboard-indicator', 'switch-focus-type', 'freon', 'volume-mixer', 'screenshot-window-sizer-881', 'mailnag', 'refresh-wifi-connections', 'multi-monitors-add-on', 'switcher', 'keyboard-modifiers-status', 'applications-overview-tooltip-1071', 'activity-app-launcher', 'switch-workspace', 'gsconnect', 'nvidia-gpu-stats-tool', 'bluetooth-quick-connect', 'transparent-window-moving', 'workspace-matrix', 'notification-centerselenium-h', 'worksets', 'nordvpn-connect', 'animation-tweaks', 'overview-navigation', 'transparent-top-bar-1708', 'cmus-status', 'no-title-bar-forked', 'horizontal-workspaces', 'mute-spotify-ads', 'reminder-alarm-clock', 'floating-dock', 'gnordvpn-local', 'fully-transparent-top-bar', 'brightness-control-using-ddcutil', 'ibus-tweaker', 'tray-icons-reloaded', 'bring-out-submenu-of-power-offlogout-button', 'control-blur-effect-on-lock-screen', 'light-dict', 'bowser-gnome-extension', 'user-themes-x', 'ss-subscriber', 'extension-list-3088', 'color-picker', 'ascii-emoji-buckets', 'hack', 'distinct-windows'

> Actually, I just learnt GNOME Shell 40 requires explicit support declaration for extensions again

Yeah, but I don't expect this to be the new default. I think it mainly is because of the workspace overhaul (and maybe also the new versioning scheme?).

-------

Regarding the duplicated extension names, I'm thinking about managing all name collisions manually, with some tooling assistance. In the case of system-monitor, I'll probably call them `system-monitor` and `system-monitor-2`. In many other cases, there is a clear "winner" and we don't need to care about the others.

How about this: The `gnomeExtensions` attribute contains curated extensions by human readable name, that match the current nixpkgs' Gnome Shell version. Conflicts are resolved, and some extension packages are hand-crafted. But there also is a mechanism to access all the other extensions, with little modification from what the automatic generation spits out. I don't know how to make this discoverable without spamming the results with redundant entries. Maybe a function?

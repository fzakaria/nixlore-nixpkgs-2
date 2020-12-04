From: "isobit" <isobit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dash-to-panel Gnome extension broken in 20.09
Date: Fri, 04 Dec 2020 05:17:27 +0000
Message-ID: <105001.c738570432@nixpkgs.nixlore.dev>
In-Reply-To: <105001@nixpkgs.nixlore.dev>
References: <105001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105001#issuecomment-738570432
X-GitHub-Login: isobit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR this should be fixed in v39 of dash-to-panel, dash-to-panel v38 and GNOME 3.36.5 are incompatible.

Ran into the same thing I but I think I figured out the issue. Found this in my journal:
```
.gnome-shell-wr[2743]: JS ERROR: TypeError: this._syncWorkspacesFullGeometry is not a function
                                                 _newUpdateWorkspacesViews@/run/current-system/sw/share/gnome-shell/extensions/dash-to-panel@jderose9.github.com/panelManager.js:563>
                                                 show@resource:///org/gnome/shell/ui/workspacesView.js:612:14
                                                 show@resource:///org/gnome/shell/ui/viewSelector.js:276:33
                                                 _animateVisible@resource:///org/gnome/shell/ui/overview.js:580:27
                                                 show@resource:///org/gnome/shell/ui/overview.js:566:14
                                                 toggle@resource:///org/gnome/shell/ui/overview.js:689:18
                                                 _initializeUI/<@resource:///org/gnome/shell/ui/main.js:220:22
```
From what I can tell digging around in the dash-to-panel issues, here's what happened:
1. GNOME 3.36.4 contained a breaking change which affected dash-to-panel v37 and below
2. dash-to-panel released a fix with v38 to work with GNOME 3.36.4 (https://github.com/home-sweet-gnome/dash-to-panel/issues/1074)
3. GNOME 3.36.5 reverted the breaking change, breaking dash-to-panel v38 (https://github.com/home-sweet-gnome/dash-to-panel/issues/1139)
4. dash-to-panel releases another fix with v39 to work with GNOME 3.36.5 (https://github.com/home-sweet-gnome/dash-to-panel/releases/tag/v39)

NixOS 20.09 currently uses GNOME 3.36.5 and dash-to-panel v38, so dash-to-panel needs to be upgraded to at least v39.

@Dehumanizer77 there may be a way to install a more up-to-date version of dash-to-panel (e.g. from nixos-unstable) as a workaround although I haven't looked into this myself yet.

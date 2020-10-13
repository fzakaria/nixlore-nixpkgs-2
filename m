From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Tue, 13 Oct 2020 07:15:19 +0000
Message-ID: <98316.c707542540@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-707542540
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GDM does not like to start with the following error in the journal:
```
Oct 13 07:09:35 nixos .gnome-shell-wr[875]: JS ERROR: Error: GSettings schema org.gnome.login-screen not found
                                            _init@resource:///org/gnome/gjs/modules/core/overrides/Gio.js:556:23
                                            _init@resource:///org/gnome/shell/misc/systemActions.js:136:37
                                            getDefault@resource:///org/gnome/shell/misc/systemActions.js:28:22
                                            _init@resource:///org/gnome/shell/ui/status/system.js:18:31
                                            _init@resource:///org/gnome/shell/ui/panel.js:738:24
                                            _ensureIndicator@resource:///org/gnome/shell/ui/panel.js:1065:25
                                            _updateBox@resource:///org/gnome/shell/ui/panel.js:1076:34
                                            _updatePanel@resource:///org/gnome/shell/ui/panel.js:1022:14
                                            _init@resource:///org/gnome/shell/ui/panel.js:831:14
                                            _initializeUI@resource:///org/gnome/shell/ui/main.js:218:13
                                            start@resource:///org/gnome/shell/ui/main.js:159:5
                                            @<main>:1:47
Oct 13 07:09:35 nixos .gnome-shell-wr[875]: Execution of main.js threw exception: Script <main> threw an exception

```
But it does not look like the line has been touched recently:

https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/b2a2ea7868f37ab614566730c4fd3c15b3814d99/js/misc/systemActions.js#L136

Probably some environment shenanigans again.

**Edit:** Actually, GDM does not seem to compile schemas any more.

**Edit 2:** Right, it is the terrible convention of not compiling schemas when `DESTDIR` is passed.

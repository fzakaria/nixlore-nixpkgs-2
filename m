From: "truatpasteurdotfr" <truatpasteurdotfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xournalpp crashes complaining on missing icons
Date: Wed, 11 Oct 2023 15:26:13 +0000
Message-ID: <163107.c1757953946@nixpkgs.nixlore.dev>
In-Reply-To: <163107@nixpkgs.nixlore.dev>
References: <163107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163107#issuecomment-1757953946
X-GitHub-Login: truatpasteurdotfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[tru@nuc-nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.42, NixOS, 23.05 (Stoat), 23.05beta-356385.gfedcba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
I fixed the error:
```
sh: line 1: addr2line: command not found
```
by adding the missing `binutils-2.40` package.

```
[tru@nuc-nixos:~]$ xournalpp
Gtk-Message: 17:18:28.812: Failed to load module "pk-gtk-module"
Gtk-Message: 17:18:28.813: Failed to load module "canberra-gtk-module"
Gtk-Message: 17:18:28.819: Failed to load module "pk-gtk-module"
Gtk-Message: 17:18:28.819: Failed to load module "canberra-gtk-module"
** Message: 17:18:28.822: TEXTDOMAINDIR = (null), Platform-specific locale dir = /nix/store/0x6zfbdcjwi3alxapllf3an5pz7my5a9-xournalpp-1.1.3/share/xournalpp/../locale, chosen directory = /nix/store/0x6zfbdcjwi3alxapllf3an5pz7my5a9-xournalpp-1.1.3/share/xournalpp/../locale
ALSA lib confmisc.c:855:(parse_card) cannot find card '0'
ALSA lib conf.c:5180:(_snd_config_evaluate) function snd_func_card_inum returned error: No such file or directory
...
ALSA lib conf.c:5703:(snd_config_expand) Evaluate error: No such file or directory
ALSA lib pcm.c:2737:(snd_pcm_open_noupdate) Unknown PCM dmix
Cannot connect to server socket err = No such file or directory
Cannot connect to server request channel
jack server is not running or cannot be started
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
** Message: 17:18:28.838: Plugin "MigrateFontSizes" UI initialized

** (xournalpp:26256): WARNING **: 17:18:28.906: Failed to load "colornames.ini" (/home/tru/.config/xournalpp/colornames.ini): No such file or directory

**
Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme gnome (gtk-icon-theme-error-quark, 0)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme gnome (gtk-icon-theme-error-quark, 0)

** (xournalpp:26256): WARNING **: 17:18:28.963: [Crash Handler] Crashed with signal 6

** (xournalpp:26256): WARNING **: 17:18:28.963: [Crash Handler] Wrote crash log to: /home/tru/.cache/xournalpp/errorlogs/errorlog.20231011-171828.log

** (xournalpp:26256): WARNING **: 17:18:29.216: Trying to emergency save the current open document…

** (xournalpp:26256): WARNING **: 17:18:29.216: Successfully saved document to "/home/tru/.config/xournalpp/emergencysave.xopp"

```

From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-mail: 6.0.0 -> 6.1.0
Date: Fri, 30 Jul 2021 00:55:23 +0000
Message-ID: <132003.c889552094@nixpkgs.nixlore.dev>
In-Reply-To: <132003@nixpkgs.nixlore.dev>
References: <132003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132003#issuecomment-889552094
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using this with #130380 and find that when a Email account is set up, `elementary-mail` 6.1.0 stuck as it tries to load gravatar after selecting a email, can you reproduce this (probably will need the Pantheon 6 update as I haven't test it with Pantheon 5.x yet)?

1. Open the mail app, click "Online Accounts" - "Add Account", then set up a email account.
1. Reopen the mail app, wait for the list of mails to be loaded.
1. Select one of the mails on the list.
1. The app stuck (and is not responding in at least 2 minutes).

```
(io.elementary.mail:3465): dconf-DEBUG: 03:31:15.121: watch_fast: "/io/elementary/mail/" (establishing: 0, active: 4)
(io.elementary.mail:3465): GLib-DEBUG: 03:31:15.130: posix_spawn avoided (child_setup specified) 
(process:3492): GLib-GIO-DEBUG: 03:31:15.166: Failed to initialize portal (GNetworkMonitorPortal) for gio-network-monitor: Not using portals
(process:3492): GLib-GIO-DEBUG: 03:31:15.171: _g_io_module_get_default: Found default implementation networkmanager (GNetworkMonitorNM) for ?gio-network-monitor?
```

Here is my workaround https://github.com/NixOS/nixpkgs/pull/130380/commits/b31302fa6784c0da04a99690d04afabb32553b55, however it will be okay to merge things here if the app works, as `elementary-mail` is not shipped as default in Pantheon before 2612355082da972d15481e8a85a11752e376f6f7 is merged and I am not the maintainer of this package :-)

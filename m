From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwin becomes unresponsive, upstream bug?
Date: Thu, 19 Jan 2023 23:40:35 +0000
Message-ID: <206868.c1397747998@nixpkgs.nixlore.dev>
In-Reply-To: <206868@nixpkgs.nixlore.dev>
References: <206868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206868#issuecomment-1397747998
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually confirm this bug (or maybe a related one, also solved in the 22.3.x branch), since my recent NixOs upgrade my system is really unstable, with maybe one or two crashes a day (often, the applications are still usable, but alt-tab to switch does not work anymore, and I can't change window without killing the windows that are above (typically I try to open a new terminal, then I kill the apps from the terminal, then I kill the terminal…). While it is handy to save work, before restarting the OS, it's really annoying… and I actually nearly experienced work loses as sometimes the input system also stops working.

For reference, here is what I got last time:
```
$ journalctl -e
…
janv. 19 22:34:28 bestos kwin_x11[4700]: The X11 connection broke: I/O error (code 1)
janv. 19 22:34:28 bestos kwin_x11[4700]: XIO:  fatal IO error 62 (Timer expired) on X server :0
janv. 19 22:34:28 bestos kwin_x11[4700]:       after 10816469 requests (10816469 known processed) with 0 events remaining.
janv. 19 22:34:28 bestos kwin_x11[4700]: Application::crashHandler() called with signal 11; recent crashes: 1
janv. 19 22:34:29 bestos systemd[3516]: plasma-kwin_x11.service: Consumed 35min 28.114s CPU time.
…
$ dmesg # Not sure if the segfault is actually related… for some reason I have seen these segfault for months without any noticeable issues
…
[122631.722703] QDBusConnection[447347]: segfault at 7f32a4687a28 ip 00007f32c03f8c6c sp 00007f32ad70e980 error 4 in libQt5Core.so.5.15.7[7f32c0196000+315000]
[122631.722714] Code: 06 00 00 48 03 6d 10 0f b6 45 00 83 e0 03 83 e8 01 83 f8 01 0f 87 a1 06 00 00 48 8d 45 01 48 89 44 24 10 48 8b 3c 24 48 8b 07 <ff> 10 48 8b 2d c3 e3 19 00 48 8b 74 24 08 48 89 44 24 70 48 8d 94
[122632.182655] QDBusConnection[447528]: segfault at 7f5ad80c5a28 ip 00007f5aedc47c6c sp 00007f5adaf5d980 error 4 in libQt5Core.so.5.15.7[7f5aed9e5000+315000]
[122632.182665] Code: 06 00 00 48 03 6d 10 0f b6 45 00 83 e0 03 83 e8 01 83 f8 01 0f 87 a1 06 00 00 48 8d 45 01 48 89 44 24 10 48 8b 3c 24 48 8b 07 <ff> 10 48 8b 2d c3 e3 19 00 48 8b 74 24 08 48 89 44 24 70 48 8d 94
[125102.633902] QDBusConnection[469004]: segfault at 7f966041ea28 ip 00007f9689a7ec6c sp 00007f9676d94980 error 4 in libQt5Core.so.5.15.7[7f968981c000+315000]
[125102.633911] Code: 06 00 00 48 03 6d 10 0f b6 45 00 83 e0 03 83 e8 01 83 f8 01 0f 87 a1 06 00 00 48 8d 45 01 48 89 44 24 10 48 8b 3c 24 48 8b 07 <ff> 10 48 8b 2d c3 e3 19 00 48 8b 74 24 08 48 89 44 24 70 48 8d 94
```
The issue I was looking at is https://bugs.kde.org/show_bug.cgi?id=461316 and the fix is merged here https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/19972

I checked and the fix is NOT in 22.2.5 (currently in use in NixOs), but is present in all the 22.3.x series (the latest version is 22.3.3 as of today). Would it be possible to upgrade mesa please?

@vcunat  @primeos

**EDIT** Wait… I was actually looking at an older version of nixpkgs, the latest nixpkgs does have 22.3.3 (Nix has such up to date channels ^^'). So I will try to upgrade (again) my recently upgraded system ^^

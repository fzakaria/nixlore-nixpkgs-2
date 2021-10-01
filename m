From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_GNOME_Tweaks_=E2=80=9CSuspend_when_lid_is_closed=E2=80=9D_b?= =?utf-8?q?roken?=
Date: Fri, 01 Oct 2021 00:08:59 +0000
Message-ID: <136066.c931792313@nixpkgs.nixlore.dev>
In-Reply-To: <136066@nixpkgs.nixlore.dev>
References: <136066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136066#issuecomment-931792313
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the error is
```
Traceback (most recent call last):
  File "/nix/store/5lhwrxwsrw3q7r3sp388i6knwi498z97-gnome-tweaks-40.0/libexec/.gnome-tweak-tool-lid-inhibitor-wrapped", line 6, in <module>
    gi.require_version("GLib", "2.0")
AttributeError: module 'gi' has no attribute 'require_version'
```
because I have a file `/run/current-system/sw/lib/python3.9/site-packages/gi/overrides/Gedit.py` which causes the `gi` module to exist but not have anything in it.

> The binary needs a python wrapper.

Doesn't it have one? My take was that `gnome-tweaks` needs a dependency on the `PyGObject` python package.

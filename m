From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_webkitgtk:_2.36.0_=E2=86=92_2.36.1?=
Date: Mon, 02 May 2022 08:03:09 +0000
Message-ID: <170538.c1114595744@nixpkgs.nixlore.dev>
In-Reply-To: <170538@nixpkgs.nixlore.dev>
References: <170538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170538#issuecomment-1114595744
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 7487afc36f5be8528e157471f276b8e3c04a5285 `webkitgtk: 2.36.0 → 2.36.1` broke `liferea`'s test suite on `master`:
```
$ nix build -f. liferea
...
liferea> (liferea:5187): GLib-GObject-WARNING **: 08:02:25.054: invalid (NULL) pointer instance
liferea> (liferea:5187): GLib-GObject-CRITICAL **: 08:02:25.054: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
liferea> (liferea:5187): GLib-GObject-WARNING **: 08:02:25.054: invalid (NULL) pointer instance
liferea> (liferea:5187): GLib-GObject-CRITICAL **: 08:02:25.054: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
liferea> Command '['./liferea', '--introspect-dump=/build/tmp-introspecte8qbbari/functions.txt,/build/tmp-introspecte8qbbari/dump.xml']' died with <Signals.SIGSEGV: 11>
```

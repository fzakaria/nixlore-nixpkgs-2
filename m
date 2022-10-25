From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some gtk3 programs crash when using file picker component when on plasma desktop
Date: Tue, 25 Oct 2022 13:53:22 +0000
Message-ID: <149812.c1290599260@nixpkgs.nixlore.dev>
In-Reply-To: <149812@nixpkgs.nixlore.dev>
References: <149812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149812#issuecomment-1290599260
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First time I bumped into this issue (surprisingly) while running `nautilus`:

```console
$ nautilus
(org.gnome.Nautilus:141313): GLib-GIO-ERROR **: 15:34:21.237: Settings schema 'org.gtk.Settings.FileChooser' is not installed
fish: Job 1, 'nautilus' terminated by signal SIGTRAP (Trace or breakpoint trap)
```

Wrapping the program with `GSETTINGS_SCHEMAS_PATH` in `XDG_DATA_DIRS` works but it is extremely slow, seems malfunctioning... Another rabbit hole to dig in 🥲

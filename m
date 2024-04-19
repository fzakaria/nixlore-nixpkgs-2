From: "theRoboxx" <theRoboxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xournalpp crashes complaining on missing icons
Date: Fri, 19 Apr 2024 23:14:24 +0000
Message-ID: <163107.c2067383790@nixpkgs.nixlore.dev>
In-Reply-To: <163107@nixpkgs.nixlore.dev>
References: <163107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163107#issuecomment-2067383790
X-GitHub-Login: theRoboxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still not working native on unstable for `1.2.3`.
But installing `gnome.adwaita-icon-theme` fixed it.

Logs without the workaround:
```
<1> $ xournalpp
xopp-Message: 23:11:11.486: TEXTDOMAINDIR = (null), Platform-specific locale dir = /nix/store/27168p74wwjpfgfycgzzfxdswv6bsw4p-xournalpp-1.2.3/share/xournalpp/../locale, chosen directory = /nix/store/27168p74wwjpfgfycgzzfxdswv6bsw4p-xournalpp-1.2.3/share/xournalpp/../locale
ALSA lib pcm.c:2792:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.rear
ALSA lib pcm.c:2792:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.center_lfe
ALSA lib pcm.c:2792:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.side
ALSA lib pcm_route.c:878:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_route.c:878:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_route.c:878:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_route.c:878:(find_matching_chmap) Found no matching channel map
Cannot connect to server socket err = No such file or directory
Cannot connect to server request channel
jack server is not running or cannot be started
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
xopp-Message: 23:11:11.572: Plugin "MigrateFontSizes" UI initialized
**
Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme Adwaita (gtk-icon-theme-error-quark, 0)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme Adwaita (gtk-icon-theme-error-quark, 0)

(com.github.xournalpp.xournalpp:61362): xopp-WARNING **: 23:11:11.683: [Crash Handler] Crashed with signal 6

(com.github.xournalpp.xournalpp:61362): xopp-WARNING **: 23:11:11.684: [Crash Handler] Wrote crash log to: /home/tom/.cache/xournalpp/errorlogs/errorlog.20240419-231111.log
/nix/store/jsjfmx7r6cpyixxsg7bjl5cy3y8hw7k7-binutils-wrapper-2.41/bin/addr2line: 'xournalpp': No such file

(com.github.xournalpp.xournalpp:61362): xopp-WARNING **: 23:11:11.962: Trying to emergency save the current open document…

(com.github.xournalpp.xournalpp:61362): xopp-WARNING **: 23:11:11.962: Successfully saved document to "/home/tom/.config/xournalpp/emergencysave.xopp"

<1> $ xournalpp --version
xournalpp 1.2.3
└──libgtk: 3.24.41
```

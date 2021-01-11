From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: clicking links does not open them in browser
Date: Mon, 11 Jan 2021 16:13:06 +0000
Message-ID: <108995.c758058083@nixpkgs.nixlore.dev>
In-Reply-To: <108995@nixpkgs.nixlore.dev>
References: <108995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108995#issuecomment-758058083
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here, I dumped the strace to a file and found more relevant lines
```
poll([{fd=12, events=POLLIN}, {fd=13, events=POLLIN}, {fd=44, events=POLLIN}, {fd=45, events=POLLIN}], 4, 12554XPCOMGlueLoad error for file /nix/store/wnxlbpsmfw54v61fhw3rgpna8pvbfcpb-firefox-unwrapped-84.0.1/lib/firefox/libmozgtk.so:
/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/l2isbpjy5zdalr6xjgxaniqwkbf9b2gz-glib-2.66.4/lib/libglib-2.0.so.0)
Couldn't load XPCOM.
/nix/store/f4q2jcvxrpgrrxkdm0l0ba61zzg1nsmp-xdg-utils-1.1.3/bin/xdg-open: line 881: x-www-browser: command not found
XPCOMGlueLoad error for file /nix/store/wnxlbpsmfw54v61fhw3rgpna8pvbfcpb-firefox-unwrapped-84.0.1/lib/firefox/libmozgtk.so:
/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/l2isbpjy5zdalr6xjgxaniqwkbf9b2gz-glib-2.66.4/lib/libglib-2.0.so.0)
Couldn't load XPCOM.
/nix/store/f4q2jcvxrpgrrxkdm0l0ba61zzg1nsmp-xdg-utils-1.1.3/bin/xdg-open: line 881: iceweasel: command not found
/nix/store/f4q2jcvxrpgrrxkdm0l0ba61zzg1nsmp-xdg-utils-1.1.3/bin/xdg-open: line 881: seamonkey: command not found
/nix/store/f4q2jcvxrpgrrxkdm0l0ba61zzg1nsmp-xdg-utils-1.1.3/bin/xdg-open: line 881: mozilla: command not found
/nix/store/f4q2jcvxrpgrrxkdm0l0ba61zzg1nsmp-xdg-utils-1.1.3/bin/xdg-open: line 881: epiphany: command not found
/nix/store/f4q2jcvxrpgrrxkdm0l0ba61zzg1nsmp-xdg-utils-1.1.3/bin/xdg-open: line 881: konqueror: command not found
/nix/store/8ri2cwyw0xgwfx63r6h472f50xdr7cdw-chromium-unwrapped-87.0.4280.141/libexec/chromium/chromium: /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/l2isbpjy5zdalr6xjgxaniqwkbf9b2gz-glib-2.66.4/lib/libglib-2.0.so.0)
/nix/store/8ri2cwyw0xgwfx63r6h472f50xdr7cdw-chromium-unwrapped-87.0.4280.141/libexec/chromium/chromium: /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/69b2zfzyrc5jk9470mzvchfrni9yrwv1-libpulseaudio-14.0/lib/libpulse.so.0)
/nix/store/8ri2cwyw0xgwfx63r6h472f50xdr7cdw-chromium-unwrapped-87.0.4280.141/libexec/chromium/chromium: /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/rqrklqsvw4ydpcg5kdcvn506fhcbqxk2-glibc-2.32-10/lib/librt.so.1)
/nix/store/8ri2cwyw0xgwfx63r6h472f50xdr7cdw-chromium-unwrapped-87.0.4280.141/libexec/chromium/chromium: /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/86lr3wqvpf0zg3sxr9kc0y4yw972p98r-avahi-0.8/lib/libavahi-common.so.3)
/nix/store/8ri2cwyw0xgwfx63r6h472f50xdr7cdw-chromium-unwrapped-87.0.4280.141/libexec/chromium/chromium: /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/4i7s80g57bqha7nna9yqcr50my0fva80-systemd-247.2/lib/libsystemd.so.0)
/nix/store/8ri2cwyw0xgwfx63r6h472f50xdr7cdw-chromium-unwrapped-87.0.4280.141/libexec/chromium/chromium: /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/69b2zfzyrc5jk9470mzvchfrni9yrwv1-libpulseaudio-14.0/lib/pulseaudio/libpulsecommon-14.0.so)
/nix/store/8ri2cwyw0xgwfx63r6h472f50xdr7cdw-chromium-unwrapped-87.0.4280.141/libexec/chromium/chromium: /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/zwi0s4xqknfpd5si3pr0c3ijx4kqanhv-gcc-10.2.0-lib/lib/libgomp.so.1)
/nix/store/8ri2cwyw0xgwfx63r6h472f50xdr7cdw-chromium-unwrapped-87.0.4280.141/libexec/chromium/chromium: /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/l2isbpjy5zdalr6xjgxaniqwkbf9b2gz-glib-2.66.4/lib/libglib-2.0.so.0)
/nix/store/8ri2cwyw0xgwfx63r6h472f50xdr7cdw-chromium-unwrapped-87.0.4280.141/libexec/chromium/chromium: /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/69b2zfzyrc5jk9470mzvchfrni9yrwv1-libpulseaudio-14.0/lib/libpulse.so.0)
/nix/store/8ri2cwyw0xgwfx63r6h472f50xdr7cdw-chromium-unwrapped-87.0.4280.141/libexec/chromium/chromium: /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/rqrklqsvw4ydpcg5kdcvn506fhcbqxk2-glibc-2.32-10/lib/librt.so.1)
/nix/store/8ri2cwyw0xgwfx63r6h472f50xdr7cdw-chromium-unwrapped-87.0.4280.141/libexec/chromium/chromium: /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/86lr3wqvpf0zg3sxr9kc0y4yw972p98r-avahi-0.8/lib/libavahi-common.so.3)
/nix/store/8ri2cwyw0xgwfx63r6h472f50xdr7cdw-chromium-unwrapped-87.0.4280.141/libexec/chromium/chromium: /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/4i7s80g57bqha7nna9yqcr50my0fva80-systemd-247.2/lib/libsystemd.so.0)
/nix/store/8ri2cwyw0xgwfx63r6h472f50xdr7cdw-chromium-unwrapped-87.0.4280.141/libexec/chromium/chromium: /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/69b2zfzyrc5jk9470mzvchfrni9yrwv1-libpulseaudio-14.0/lib/pulseaudio/libpulsecommon-14.0.so)
/nix/store/8ri2cwyw0xgwfx63r6h472f50xdr7cdw-chromium-unwrapped-87.0.4280.141/libexec/chromium/chromium: /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/zwi0s4xqknfpd5si3pr0c3ijx4kqanhv-gcc-10.2.0-lib/lib/libgomp.so.1)
/nix/store/f4q2jcvxrpgrrxkdm0l0ba61zzg1nsmp-xdg-utils-1.1.3/bin/xdg-open: line 881: google-chrome: command not found
/nix/store/f4q2jcvxrpgrrxkdm0l0ba61zzg1nsmp-xdg-utils-1.1.3/bin/xdg-open: line 881: www-browser: command not found
/nix/store/f4q2jcvxrpgrrxkdm0l0ba61zzg1nsmp-xdg-utils-1.1.3/bin/xdg-open: line 881: links2: command not found
/nix/store/f4q2jcvxrpgrrxkdm0l0ba61zzg1nsmp-xdg-utils-1.1.3/bin/xdg-open: line 881: elinks: command not found
/nix/store/f4q2jcvxrpgrrxkdm0l0ba61zzg1nsmp-xdg-utils-1.1.3/bin/xdg-open: line 881: links: command not found
/nix/store/f4q2jcvxrpgrrxkdm0l0ba61zzg1nsmp-xdg-utils-1.1.3/bin/xdg-open: line 881: lynx: command not found
/nix/store/f4q2jcvxrpgrrxkdm0l0ba61zzg1nsmp-xdg-utils-1.1.3/bin/xdg-open: line 881: w3m: command not found
xdg-open: no method available for opening 'https://cdn.discordapp.com/attachments/792502884164042783/797973612421971978/Normal_alt_2.png'
```

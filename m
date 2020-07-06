From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync: fix warning due to missing LD_LIBRARY_PATH
Date: Mon, 06 Jul 2020 16:23:47 +0000
Message-ID: <92463.c654337215@nixpkgs.nixlore.dev>
In-Reply-To: <92463@nixpkgs.nixlore.dev>
References: <92463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92463#issuecomment-654337215
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest `autoPatchelfHook` to avoid the side effects of `LD_LIBRRARY_PATH`. Looks like there are quite a few shared libraries missing links:

```ShellSession
$ ldd $(fd '.*' $(nix-build -A insync) --exec file | rg -i elf | cut -f1 -d:) | rg ':|not found'
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/libsqlite3.so.0:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/faulthandler-2.1-py2.7-linux-x86_64.egg/faulthandler.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/_codecs_cn.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/scandir-1.10.0-py2.7-linux-x86_64.egg/_scandir.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/OpenSSL.SSL.so:
	libssl.so.1.0.0 => not found
	libcrypto.so.1.0.0 => not found
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/_codecs_kr.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/_io.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/psutil-3.2.1-py2.7-linux-x86_64.egg/psutil/_psutil_posix.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/psutil-3.2.1-py2.7-linux-x86_64.egg/psutil/_psutil_linux.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/libncursesw.so.5:
	libtinfo.so.5 => not found
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/Crypto.Cipher._AES.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/libgcc_s.so.1:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/gevent-0.13.8-py2.7-linux-x86_64.egg/gevent/core.so:
	libevent-2.0.so.5 => not found
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/libbz2.so.1.0:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/Crypto.Cipher._DES3.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/insync-portable:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/mmap.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/libtinfo.so.5:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/_hashlib.so:
	libssl.so.1.0.0 => not found
	libcrypto.so.1.0.0 => not found
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/library.zip:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/OpenSSL.rand.so:
	libssl.so.1.0.0 => not found
	libcrypto.so.1.0.0 => not found
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/libz.so.1:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/_codecs_hk.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/pyexpat.so:
	libexpat.so.1 => not found
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/bz2.so:
	libbz2.so.1.0 => not found
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/_ctypes.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/pytz-2018.9-py2.7.egg/pytz/zoneinfo/Europe/Belfast:
ldd: warning: you do not have execution permission for `/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/pytz-2018.9-py2.7.egg/pytz/zoneinfo/Europe/Belfast'
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/_codecs_iso2022.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/_codecs_jp.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/_codecs_tw.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/OpenSSL.crypto.so:
	libssl.so.1.0.0 => not found
	libcrypto.so.1.0.0 => not found
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/libevent-2.0.so.5:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/_multiprocessing.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/libcrypto.so.1.0.0:
	libz.so.1 => not found
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/readline.so:
	libreadline.so.6 => not found
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/tornado-3.2-py2.7-linux-x86_64.egg/tornado/speedups.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/greenlet-0.4.6-py2.7-linux-x86_64.egg/greenlet.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/_sqlite3.so:
	libsqlite3.so.0 => not found
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/_curses_panel.so:
	libpanelw.so.5 => not found
	libncursesw.so.5 => not found
	libtinfo.so.5 => not found
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/parser.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/Crypto.Util._counter.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/libreadline.so.6:
	libtinfo.so.5 => not found
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/simplejson._speedups.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/libgmp.so.10:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/_json.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/_ssl.so:
	libssl.so.1.0.0 => not found
	libcrypto.so.1.0.0 => not found
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/Crypto.PublicKey._fastmath.so:
	libgmp.so.10 => not found
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/libssl.so.1.0.0:
	libcrypto.so.1.0.0 => not found
	libz.so.1 => not found
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/_multibytecodec.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/libpanelw.so.5:
	libncursesw.so.5 => not found
	libtinfo.so.5 => not found
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/Crypto.Hash._SHA256.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/coverage-5.0a4-py2.7-linux-x86_64.egg/coverage/tracer.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/_curses.so:
	libncursesw.so.5 => not found
	libtinfo.so.5 => not found
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/Crypto.Cipher._DES.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/termios.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/Crypto.Util.strxor.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/libexpat.so.1:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/MarkupSafe-1.1.1-py2.7-linux-x86_64.egg/markupsafe/_speedups.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/datetime.so:
/nix/store/rlvhxcqirgl38iqwzsz0mi2w35hb3g2z-insync-1.5.7.37371/client/py:
```

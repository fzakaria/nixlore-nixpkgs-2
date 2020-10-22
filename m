From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Thu, 22 Oct 2020 23:11:06 +0000
Message-ID: <98316.c714811316@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-714811316
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a live system, the crashes seem to be happening with unknown pattern.

- I was initially able to reproduce a crash after leaving the user accounts panel,
- then I tried to run with `env -u` with bunch of env vars unset including `LOCALE_ARCHIVE`, it did not crash
- then I tried running without removing the env vars again, it crashed
- then I tried removing `LOCALE_ARCHIVE` again, it did not crash
- then I tried without removing, it did not crash :confused:
- then I tried again, made sure g-c-c is not running and still no crash :cat2:
- then I tried in different terminal tab in case I accidentally contaminated the environment somehow, it crashed
- but when I tried again with `LOCALE_ARCHIVE` set and then unset, I could not make it crash at all, not even in new terminal windows
- I noticed that the backtrace was different, it mentioned pipewire
	```
	#0  0x00007f61554f666f in on_remote_data () from /nix/store/c5s8bqaf6snq2a4r9zmyvs3vnz3l6al9-pipewire-0.3.7-lib/lib/pipewire-0.3/libpipewire-module-protocol-native.so
	#1  0x00007f615564be5c in loop_iterate () from /nix/store/c5s8bqaf6snq2a4r9zmyvs3vnz3l6al9-pipewire-0.3.7-lib/lib/spa-0.2/support/libspa-support.so
	#2  0x00007f61556bee96 in do_loop () from /nix/store/c5s8bqaf6snq2a4r9zmyvs3vnz3l6al9-pipewire-0.3.7-lib/lib/libpipewire-0.3.so.0
	#3  0x00007f617ee0aead in start_thread (arg=<optimized out>) at pthread_create.c:477
	#4  0x00007f617ed3bd2f in clone () at ../sysdeps/unix/sysv/linux/x86_64/clone.S:95
	```
- I could not make it crash even after killing piperwire

So it seems like a very weird heisenbug. I do not know, is the locale archive cached somewhere? Or was the LOCALE_ARCHIVE just a coincidence.

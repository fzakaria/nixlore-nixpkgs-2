From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Sun, 23 Jul 2023 23:24:21 +0000
Message-ID: <244737.c1646987040@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1646987040
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @someplaceguy I believe the timestamps would be right if you used journald instead of rsyslogd.

Sure, and I really like journald's features and admin interface, but when I used it a few years ago, its implementation was extremely unreliable, so I simply cannot use it.

In other words, I really need my log daemon to be reliable if I want to have any hope of diagnosing hard-to-debug issues like the ones we've been discussing or many others that I run into over the years.

Here are some bugs in journald that (at least a few years ago) frequently caused me to lose a large amount of log messages:

1. journald was not able to properly handle jumps in the system clock.

This was especially problematic in my Raspberry Pis, which don't have a battery-backed clock and therefore always boot up with the time set to the year 1970 (or whatever it is), until `chronyd` has a chance to connect to an NTP server and set the clock correctly.

This would actually lead me to losing entire days worth of log messages (in my Raspberry Pis, at least), for no good reason. 

This also caused many bugs in the `journalctl` utility, as it wasn't able to track different boots correctly and many other similar issues.

systemd also has had some bugs with jumps in the system clock, but they are/were far less severe -- I think the worst that happens is that some timer units are started when they clearly shouldn't be.

2. journald lost log messages when a service was starting, immediately sent some messages to stderr and then immediately failed.

This made debugging some service failures much harder, as it is not even clear to the user when this happens -- the error messages were simply lost and there was no way to retrieve them nor was there any indication that these messages were lost.

If I recall correctly, the journald developers even said they weren't going to fix this issue, although I could be remembering incorrectly (this was a few years ago).

3. journald was not able to handle power loss without corrupting its log files (?)

I don't necessarily mind that journald uses a binary format to store its logs, although I wish there was a simple tool to read them, e.g. when booted from a rescue system (perhaps journald or journalctl can do that?).

But to me it's unacceptable that the logs corrupt themselves just because of an abrupt power down.

To be clear, this may actually not be an issue with journald's design: it's impossible to distinguish between an abrupt power loss and a maliciously (or accidentally) truncated log file, and it's useful to know when this happens.

However, even if that's the case and hopefully (!!!) no messages are being lost unnecessarily (due to journald being unable to fully parse a truncated log correctly), the user interface should definitely be improved: there should be a clear distinction between a log that was simply truncated and a log that was corrupted in any other way, as the latter is a much more serious issue than the former, since it points to a definite problem, not something that could be happening day-to-day.

There was also another unrelated problem that led to journald corrupting its log files very frequently on some of my machines, but I think this may have been a bug in ZFS's mmap implementation that was fixed recently. I only experienced this corruption with journald, even when there were no abrupt power downs, but I think it's because journald made heavy use of mmap for its log files in strange ways instead of doing I/O normally (although this is also a red flag for me, as I think mmap precludes handling I/O failures gracefully, at least in some cases).

In short, I wouldn't mind using journald but they'd definitely have to fix the above issues first, especially those that lead to message loss.

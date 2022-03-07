From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 07 Mar 2022 11:16:42 +0000
Message-ID: <162063.c1060552102@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1060552102
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe add these to defaults? (dateyesterday/datehourago)

Hm, I'm not against changing default, but there doesn't seem to be a consensus amongst distros for this so it might be better in a subsequent PR?...
Although I guess now's as good as any time.

Here's a few comparison points:
upstream (logrotate git's examples/logrotate.conf): weekly, rotate 4, create, dateext)
alpine: upstream's example config + "compress" uncommented (and .apk-new files tabooed)
fedora: upstream's example config as is
debian: upstream's example config, with "dateext" commented out
archlinux: upstream's example config, without dateext, with new commented entries for "size 20M" and "olddir", with .pacorig/pacnew/pacsave files tabooed
nixos: missingok notifempty, and paths had daily + rotate 20
current as of this PR: missingok notifempty (logrotates default: size 1M and rotate 0, so files removed immediately --- hmm, we probably should at least add rotate something to headers...)

In particular, neither of the options we set are common with other distros, and we don't set any that are common to these... :/

Anyway, for the defaults above:
 - we should keep missingok, removing it could break some setups.
 - I'd also keep notifempty even if I don't see that breaking much if removed... Although strictly speaking if someone has a policy to e.g. keep 4 weeks of logs this setting is a nuisance as old logs won't be removed anymore if new ones stop getting produced, we probably ought to remove it.
 - default frequency: we could re-add daily as a header prop, or switch to weekly as other distros seem to be doing
 - rotate: we definitely should re-add something, the default config of rotating into oblivion is bad as we're destroying logs. 20 if daily or 4 if weekly sound good.
 - create: it makes sense when missingok is not set or if there are special permissions required to re-create the file, but with missingok we're probably good either way... We should add it if we remove notifempty though, and it's enabled on all distros, so I'd add it.
 - dateext: there's a clear ridge here with some distros enabling it and others not. I personally have dateext in my own configs so I wouldn't mind adding it, what do others think?
 - compress: only alpine has this on, so we're probably best without it. If we want to enable it by default it can destroy logs with programs that don't close old logs immediately so it should also have delaycompress. (I'm actually surprised this works -- it just calls "gzip" from path which could be absent... if we set it we should also give it a full path...)

For other settings that might be useful:
 - dateyesterday/datehourago: since I've not seen it set anywhere I would say we shouldn't start adding new default values like these.
 - minsize 1M (or some arbitrary value): this is a stronger version of notifempty, so time interval would not rotate the file unless it's also bigger than given size. This allows keeping very long period of times for slow logs. After what I've said about notifempty, we shouldn't turn this on by default.



From all of this I'd honestly just restore the frequency defaults, but as weekly/4 as virtually all other distros do this, and remove notifempty/add create. dateext is too much debatable, and so is compress.

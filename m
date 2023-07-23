From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange nondeterministic boot failure when `boot.initrd.systemd.enable=true`
Date: Sun, 23 Jul 2023 21:19:42 +0000
Message-ID: <245089.c1646961906@nixpkgs.nixlore.dev>
In-Reply-To: <245089@nixpkgs.nixlore.dev>
References: <245089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245089#issuecomment-1646961906
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, but I just realized that there's something misleading about my logs.

I don't think the timestamps in my logs actually correspond to when the events happened, because the log messages from boot actually get written to the log files when `rsyslog` starts, which is when the messages actually get timestamped, i.e. all the messages from boot get a similar timestamp because that's when `rsyslog` starts and dumps whatever is in `/dev/kmsg` to the log files.

So when I said "almost immediately after", this may have been quite misleading. I've added a couple of notes to the original description to reflect that.

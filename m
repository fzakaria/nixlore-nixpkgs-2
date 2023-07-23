From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using systemd in initrd, journald's configuration is not respected
Date: Sun, 23 Jul 2023 20:22:20 +0000
Message-ID: <244892.c1646951192@nixpkgs.nixlore.dev>
In-Reply-To: <244892@nixpkgs.nixlore.dev>
References: <244892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244892#issuecomment-1646951192
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have confirmed that if I copy the full contents of my `/etc/systemd/journal.conf` file into the `boot.initrd.systemd.contents."/etc/systemd/journald.conf".text` option, then all the issues I mentioned above are fixed, namely:

1. `journalctl -b` no longer shows any messages, as it should be expected.
2. Lots and lots of boot messages that didn't get logged before now do appear in my logs, so they presumably got sent to `/dev/kmsg` in the first stage(s) of boot and rsyslog wrote them to the various `/var/log/*.log` files when it started.

Thanks!

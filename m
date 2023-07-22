From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using systemd in initrd, journald's configuration is not respected
Date: Sat, 22 Jul 2023 20:08:43 +0000
Message-ID: <244892.c1646662630@nixpkgs.nixlore.dev>
In-Reply-To: <244892@nixpkgs.nixlore.dev>
References: <244892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244892#issuecomment-1646662630
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some additional issues going on here, I think:

1. Even though `journalctl -b` shows messages for the current boot, it doesn't seem to be storing these messages persistently in `/var/log/journal/...`.
2. Consequently, `journalctl` is not able to show messages for previous boots that had the same configuration.
3. More importantly, `journald` doesn't seem to be forwarding messages to `/dev/kmsg` during the initial stages of the boot, so the messages that `journalctl -b` shows are not being sent to `/dev/kmsg`, thus not being captured by `rsyslog` (when configured to log messages from `/dev/kmsg`) and therefore are not being stored persistently anywhere.

However, messages that don't go through `journald`, or that go through `journald` after the system has booted, do get stored persistently by `rsyslog`.

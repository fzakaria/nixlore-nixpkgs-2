From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Sun, 23 Jul 2023 23:57:13 +0000
Message-ID: <244737.c1646995297@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1646995297
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ElvishJerricco Sorry, I misinterpreted you. I thought you were suggesting me to switch to journald.

I was suggesting that you try it for a couple of boots just to get the more useful logs. The ordering of systemd-related events is very very important in this context and I expect journald to order those most correctly, especially if you're saying rsyslogd can't get the timestamps right.

> The NixOS configuration for this system (my laptop) is 2 thousand lines of code

Your entire 2Kloc config isn't necessary, but the bits that have anything to do with initrd would be very important to this issue. Anything at all that affects the generation of initrd, the activation scripts, or the `postBootCommands` should pretty much cover anything we'd need to see to understand an initrd failure. Like if you have any `boot.initrd.{pre,post}{Mount,Device,LVM}Commands` style options, then consider that those don't work in systemd stage 1: https://github.com/NixOS/nixpkgs/pull/227633

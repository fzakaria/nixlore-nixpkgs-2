From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Thu, 27 Jul 2023 08:48:03 +0000
Message-ID: <244737.c1653176867@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1653176867
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: after reboot everything works fine. Not sure what actually happened the first time.

Based on this comment, I decided to try rebooting the problematic generation again.

Attempt 1: same as the first time, an apparently normal boot, but no wrappers, sudo, firejail etc.
Attempt 2: systemd went to emergency mode failing to switch root, as in #245089. I hit enter to let it continue, and it did, system came up, and everything is fine (this is what I'm running now).

So there's definitely something racy involved.

I'm going to look at differences between them.  I don't have any custom changes to nixpkgs, and nothing particularly unusual in my config. Can also share logs if that's useful, but I'll see what else I can spot first.

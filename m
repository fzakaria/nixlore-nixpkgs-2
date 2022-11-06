From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some systemd timers don't start until systemd restart
Date: Sun, 06 Nov 2022 11:14:19 +0000
Message-ID: <199708.c1304776510@nixpkgs.nixlore.dev>
In-Reply-To: <199708@nixpkgs.nixlore.dev>
References: <199708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199708#issuecomment-1304776510
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All my other systemd timers (fstrim, logrotate, and systemd-tmpfiles-clean) seems to be working fine atm, so It might be because of some incompatibility between the specific modules (system.autoUpgrade and nix.gc.automatic) and systemd

I'm not entirely sure I understand what's the problem here. Some timers wake up your system when suspended, but then don't run, and some do? Or in general, you didn't see any timer recently run properly after being woken up by suspend?

If it's only some timers, I'd probably propose carefully inspecting the timer definitions, see if you can spot any difference.

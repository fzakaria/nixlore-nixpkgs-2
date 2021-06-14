From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use systemd Out-Of-Memory Killer
Date: Mon, 14 Jun 2021 09:23:54 +0000
Message-ID: <113903.c860537443@nixpkgs.nixlore.dev>
In-Reply-To: <113903@nixpkgs.nixlore.dev>
References: <113903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113903#issuecomment-860537443
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But yes, for a desktop system, where your use-case is “don’t hang my desktop indefinitely when the load goes over 1 per CPU” I’ve had much success with just enabling `earlyoom`.
It will even kill single hungry browser tabs, since modern browsers spawn one process per tab.

Maybe both can be productively used together. Given that `systemd-oomd` works with cgroups, it sounds like it’s best for a server environment where everything is managed by systemd services.

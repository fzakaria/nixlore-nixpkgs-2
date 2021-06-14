From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use systemd Out-Of-Memory Killer
Date: Mon, 14 Jun 2021 09:19:38 +0000
Message-ID: <113903.c860534653@nixpkgs.nixlore.dev>
In-Reply-To: <113903@nixpkgs.nixlore.dev>
References: <113903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113903#issuecomment-860534653
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops sorry wrong button.


> I have managed to [hack around xmonad](https://github.com/kanashimia/nixos/blob/e2931ba7c3e59392b73085f7b6e04197a8df8831/modules/window-managers/xmonad/xmonad.hs#L20-L26) to start every app in a separate cgroup using `systemd-run` , but requiring every user to do this is bogus.

I would love to have a “thing” that captures orphaned processes into a systemd-run context, but idk if you can change cgroups after the fact. Getting these cgroups right “by construction” will require a lot of patching and policy and setup to existing tools. (Maybe a `LD_PRELOAD` around execve? But hard to get correct in general without breaking everything horribly.)

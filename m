From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 22 Oct 2024 06:58:24 +0000
Message-ID: <216245.c2428410726@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-2428410726
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > For now, I'd say I had it like 10% of the times I suspended my laptop, not ideal but usable.
> > 
> > 
> > On my laptop, it only works 10% of the time. Peculiar behavior.
> 
> I haven't encountered this issue after several logins, I only encountered a stuck when adding my face. If you're using gnome, I suspect it's due to a bug in gdm(maybe? but I haven't encountered this problem on other distros). When you login too fast after just booting your computer, e.g. using howdy or autologin, it gets stuck. A workaound is to add these:
> 
> ```
>   systemd.services."getty@tty1".enable = false;
>   systemd.services."autovt@tty1".enable = false;
> ```

The issue generally occurs when waking up from suspend. Do you often use suspend ?
I use Hyprland and and don't have a DM.

I disabled it for now, it breaks less often than what I read here, but it tends to break at the worst time...
It seems that the more time the system stays in suspend, the more likely it is to occur, but it's just a feeling.

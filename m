From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add programs.smartctl.enable option
Date: Mon, 25 Jul 2022 15:51:46 +0000
Message-ID: <182824.c1194260918@nixpkgs.nixlore.dev>
In-Reply-To: <182824@nixpkgs.nixlore.dev>
References: <182824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182824#issuecomment-1194260918
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can you provide examples of distributions where this is implemented?
> 
> Not right now. From prior experience, this type of thing is out of scope from most FHS distributions. (AFAIR, they just tell users to manually tweak permission bits on existing package files.)

I'm pretty sure that no legacy distro encourages manual permission tweaking on files covered by package manager. Doesn't mean that you can't, of course.

> > It seems of quite niche use.
> 
> Perhaps. But it seems to be needed for https://gallery.munin-monitoring.org/plugins/munin-2.0/hddtemp_smartctl/ and https://github.com/prometheus-community/node-exporter-textfile-collector-scripts/blob/master/smartmon.py. (Those two I've had first hand experience with.)

A more idiomatic approach would be to add wrapping as a dependency of such derivations, rather that enabling it globally via a module.

> > Also the SUID approach is inherently less secure than adding a rule to security.sudo.extraRules.
> 
> Why? (I'm here to learn.)

SUID is a blanket permission granting. The only "authorizing" thing is group membership, having that you basically have root. Sudo allows for more fine-grained and explicit approach: you can tweak users, groups, hosts etc. `capabilities` allow not having full root in the first place, only the needed bits. `smartctl` is not only a monitoring tool, it can change the device (in a potentially destructive way).

> > Is it really needed in nixpkgs?
> That's what I'm asking the community. I don't have strong opinion.

I'm certainly not convinced, at least in this form.

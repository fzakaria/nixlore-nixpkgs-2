From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] logrotate service enhancements
Date: Sat, 26 Feb 2022 18:30:20 +0000
Message-ID: <159187.c1052426774@nixpkgs.nixlore.dev>
In-Reply-To: <159187@nixpkgs.nixlore.dev>
References: <159187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159187#issuecomment-1052426774
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I've made the default value of logrotate.enable be true if any path is defined, so it's not needlessly enabled.

Unless I'm mistaken, it is effectively on by default due to the btmp/wtmp paths defined for systemd?

As described in more detail in https://github.com/NixOS/nixpkgs/issues/162001 this change adds 60 MB to installation media closures as well as quite some build time (note the root cause isn't this PR per se).

Although the size problem can be remediated in multiple ways, in context of this PR I can't help but note:
1. Rotating system login records (btmp/wtmp) only makes sense if they've grown prohibitively large. On many machines, this doesn't occur that quickly. At least not on mine. If the average use case benefit is only rotating btmp/wtmp, then I'd prefer not to add 60 MB to rotate my 300 kB wtmp ;)

2. Needlessly rotating system login records may destroy valuable audit logging on multi user machines.

As for item 2, a quick check of Arch / Debian / CentOS shows:
- CentOS does not rotate btmp/wtmp by default
- Arch and Debian use the same interval, but specify `minsize 1M`  on `wtmp` to not rotate succesful logins unless needed.

I suggest at least following up with a PR to set `minsize` on `wtmp`, less sure about the first issue (#162001)

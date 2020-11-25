From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Wed, 25 Nov 2020 21:54:57 +0000
Message-ID: <97702.c733963047@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-733963047
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whatever the reason maybe, what did you want to change in the mpd module?

I would remove the usage of `tmpfiles` from the module.

For a [number](https://github.com/NixOS/nixpkgs/issues/80827) of [reasons](https://github.com/NixOS/nixpkgs/issues/81910) it is too difficult to make valid assumptions about a systems filesystem layout, networked mounts, ACLs, and other unknown unknowns. This makes using `tmpfiles`, which only run on system activation, or worse yet sporadically on a timer, too difficult to reasonably support from an OS point of view. Much like how we only provision system users and groups when the sysadmin doesn't specify any custom values, in **most** situations we should only provision state directories when the sysadmin doesn't specify any custom values.

I'll likely file a PR to do this sometime soon... something like [this](https://github.com/NixOS/nixpkgs/compare/master...aanderse:mpd?expand=1).

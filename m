From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: stable supports up to Linux 6.4
Date: Wed, 26 Jul 2023 23:05:23 +0000
Message-ID: <245561.c1652660319@nixpkgs.nixlore.dev>
In-Reply-To: <245561@nixpkgs.nixlore.dev>
References: <245561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245561#issuecomment-1652660319
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd let you ask what is the "same level of testing" as the one ZFS is doing.

Anyway, it's out of question of keeping EOL kernels in nixpkgs IMHO,
especially for ZFS.

Now, what is only left is introducing an extra layer of distinction between
latestTestedByZFSTeam and latestPossible I guess?

Filesystem bugs are definitely danger zone, but I don't think that ZFS 2.2
is going to make this easier for anyone given the state of upstream.

Anyone who really needs a extremely high level of guarantee should probably
stay on NixOS LTS kernels (or better : NixOS stable releases). We cannot
guarantee that nixos-unstable will guarantee bump less rides for that.

Though I am open to alternative solutions, but if we cannot reach consensus
in the next days, I am inclined to regress latest to 6.1 and 6.3 drop
should proceed. EOL kernels should be dropped as soon as possible.

Le jeu. 27 juil. 2023 à 00:58, ius ***@***.***> a écrit :

> First of all: really appreciate the effort of trying to avoid stepping zfs
> compat backwards. Thanks!
>
> That said, I *am* slightly concerned about deviating from upstreams'
> stability guarantees. According to this comment
> <https://github.com/openzfs/zfs/issues/14024#issuecomment-1292633207>
> from a ZFS developer:
>
> The version in the META file represents latest kernel which we have
> tested. Fast moving downstream distributions, and end users building from
> source, are always welcome to perform their own testing and bump that max
> version as they see fit. What we want to avoid is misleading anyone about
> what has, and has not, been tested by the developers.
>
> I don't think we can match the same level of testing, or can we?
> Filesystem bugs are danger zone™
>
> Personally, I'd prefer keeping EOL kernels around until zfs formally
> catches up, but that touches on another (controversial) debate..
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/245561#issuecomment-1652652698>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRDLHMHL6KMQD5MXQUTXSGOIVANCNFSM6AAAAAA2Y3KIXE>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>

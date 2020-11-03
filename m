From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: mutually exclusive services; application to acme
Date: Tue, 03 Nov 2020 19:29:57 +0000
Message-ID: <102387.c721331205@nixpkgs.nixlore.dev>
In-Reply-To: <102387@nixpkgs.nixlore.dev>
References: <102387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102387#issuecomment-721331205
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to me to overlap somewhat with the Conflicts= relationship? It certainly feels awkward… :/

It is different from Conflict in a way similar to how Wants is different from After.
The manpage reads:

>        Conflicts=
           A space-separated list of unit names. Configures negative requirement dependencies. If a unit has a Conflicts= setting on another unit, starting the former will stop the latter and
           vice versa.
           Note that this setting does not imply an ordering dependency, similarly to the Wants= and Requires= dependencies described above. This means that to ensure that the conflicting unit
           is stopped before the other unit is started, an After= or Before= dependency must be declared. It doesn't matter which of the two ordering dependencies is used, because stop jobs
           are always ordered before start jobs, see the discussion in Before=/After= below.
           If unit A that conflicts with unit B is scheduled to be started at the same time as B, the transaction will either fail (in case both are required parts of the transaction) or be
           modified to be fixed (in case one or both jobs are not a required part of the transaction). In the latter case, the job that is not required will be removed, or in case both are not
           required, the unit that conflicts will be started and the unit that is conflicted is stopped.




You cannot start conflicting services at the same time, whereas you can start services in the same mutex, they will just be queued and actually started one at a time. This is what the nixos test tests.

-----

> RandomizedDelaySec= in the relevant .timer files set to a big value might also help you.

It does not help if it is really true that lego corrupts its state when two renewal are started at the same time. Especially because nixos-rebuild tends to start them all at the same time.


----



> Doesn't this seem like a shortcoming of upstream systemd if the software can't do this? The NixOS community has had success in the recent past asking upstream for features.

This is a valid point. Personally I'm not interested in doing this work, but if it is estimated that this is the better way to go, I'll close this.

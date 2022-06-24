From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logrotate service does not use upstream systemd unit
Date: Fri, 24 Jun 2022 21:18:09 +0000
Message-ID: <178867.c1165947927@nixpkgs.nixlore.dev>
In-Reply-To: <178867@nixpkgs.nixlore.dev>
References: <178867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178867#issuecomment-1165947927
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the cc.

There's no reason except nobody did it, no. I wasn't aware of this service when I did my rework and don't personally feel strongly about using upstream service units.

We could use the upstream unit with a symlink to /etc/logrotate.conf and/or overriding just the start action whichever looks better.
The hardening options probably ought to be somehow copied if the immediate check service is kept (I'd like it to), otherwise it might not fail if the hardening introduce some regressions making the check less useful, but that's not a hard requirement either.


I don't think I'll be implementing that switch in the forseeable future but would be happy to review/test if anyone does, and the tests in nixosTests.logrotate should be enough to do this fearlessly so that'd be a good first issue if we have such a label.

(EDIT: missed negation...)

From: "pkern" <pkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/spamassassin: Avoid network dependency on boot
Date: Tue, 05 Jan 2021 15:44:25 +0000
Message-ID: <103902.c754716997@nixpkgs.nixlore.dev>
In-Reply-To: <103902@nixpkgs.nixlore.dev>
References: <103902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103902#issuecomment-754716997
X-GitHub-Login: pkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we exit $rc at the end of that script?

sa-compile is only called when rc=0 and then the script returns the exit code of that. That's probably unfortunate in case sa-compile fails and systemd treats this as acceptable per `SuccessExitStatus`. Maybe it'd make sense to run sa-compile in its own unit somehow. This all seems messy, but "exit $rc" would not help. :/

> Could we use a path unit to do this instead of an ExecStartPost? (systemd.path(5))

I naively don't see how given that we'd need some notion that the updating and compiling is done. The last action sa-compile (currently) performs is copying to `/var/lib/spamassassin/<perlver>/<saver>/bases_body_0.pl`, but that seems odd to depend on.

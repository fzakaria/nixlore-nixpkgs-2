From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: requires database"
Date: Tue, 13 Jun 2023 14:09:52 +0000
Message-ID: <237544.c1589395954@nixpkgs.nixlore.dev>
In-Reply-To: <237544@nixpkgs.nixlore.dev>
References: <237544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237544#issuecomment-1589395954
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about we add a sleep timer in the ExecStartPre to make sure gitea starts after postgres is fully operational. I don't love the idea, but it's better than a hard crash.

Did you actually have an issue with that? I can't remember a single time where this happened to me (and I maintain quite a bunch of machines at work where this _could_ happen and additionally a few more personal ones). Also, `postgresql.service` is of type `notify` which means that it notifies on its own when it's ready.

That said: if I start `gitea.service` and I have a local DB I want to ensure that systemd also _starts_ `postgresql.service` (i.e. not an ordering requirement - that's what `After=` is for, but a relationship that comes into effect when starting/stopping things) and this is what Wants/Requires is for.

Now if I want to perform a maintenance on a DB server on a machine, I'd like to ensure that all services using it are stopped. That means when running `systemctl stop postgresql.service`, it also stops everything that has `Requires=postgresql.service` defined. So IMHO that choice is correct.

Now to your issue: it should be checked whether a local postgres instance is desired (e.g. by looking at the db url) and if that's not the case, skip the `requires`/`after` declaration.

But all in all :-1: to the current approach in here.

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: requires database"
Date: Sat, 17 Jun 2023 17:07:41 +0000
Message-ID: <237544.c1595809089@nixpkgs.nixlore.dev>
In-Reply-To: <237544@nixpkgs.nixlore.dev>
References: <237544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237544#issuecomment-1595809089
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While semantically correct (gitea will not work without a functioning postgres), it can add some complexity for people doing manual stops.

Well I don't want my software to misbehave in weird (perhaps unexpected) ways by ignoring that the database just went offline. It is a perfectly reasonable default to make sure this doesn't happen.

> Which is not true. After already does that.

Not necessarily: `After=` only takes effect if both units are started in the same transaction (e.g. `systemctl start postgresql gitea`). So with both services being down and only starting `gitea.service` (without `Requires=` being set), `postgresql.service` will remain inactive.

> So if I do a simple systemctl restart postgresql all dependent services will be stopped, but not started again

This is not correct:

```
[root@cloud:/etc/systemd/system]# systemctl cat wiki-js|grep Requires=
Requires=postgresql.service

[root@cloud:/etc/systemd/system]# systemctl restart postgresql

[root@cloud:/etc/systemd/system]# systemctl is-active wiki-js
active
```

> PostgreSQL will be started and eventually all dependent services will restart and work as expected.

Nope. For restarts there's a rate-limiting (StartLimitIntervalSec/StartLimitBurst and Default*) and if that rate-limiting is reached, restart attempts will be given up (which is btw perfectly reasonable because then you can configure your monitoring to send an alert if a critical service has reached a failed state). In other words, you still have to restart here (unless you're in some kind of crash loop).

Right now we have explicit ordering, that means that gitea will only start up correctly if a necessary precondition is met, i.e. postgresql is there. And if this precondition "disappears", gitea will be stopped (for e.g. maintenance work).

So again, I think that this is the correct behavior and the proper fix for this bug (gitea not starting up with a remote database) is to place `requires = ` behind `createLocally && usePostgres`.

If you want to have a general change in nixpkgs about this - this is by far not the only service using requires for that purpose - please file a ticket for that discussion, but arbitrarily doing different things on different services for the same use-case isn't very nice.

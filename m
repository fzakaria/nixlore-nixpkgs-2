From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: requires database"
Date: Wed, 14 Jun 2023 15:40:58 +0000
Message-ID: <237544.c1591505134@nixpkgs.nixlore.dev>
In-Reply-To: <237544@nixpkgs.nixlore.dev>
References: <237544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237544#issuecomment-1591505134
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I will give one last example of why I think `requires`/`wants` are bad for NixOS services:

Lets say you have PostgreSQL running and 10 services that depend on it. You need to stop PostgreSQl so you do:

`systemctl stop postgresql`

With how it is now in NixOS, non of the services uses require so:

* postgresql stops
* Each service will notice that postgres is gone. It can either handle the problem itself by showing a error page, having only limited functionality or alerting the admin. Or it simply crashes.
* Crashed services will continuously try to restart according to their restart config

If I know what I doing, I might have a good reason to just stop PostgreSQL and the system does not limit me in my choices and lets me simply stop it without impacting any of the other services. If I don’t know what I am doing, the worst thing that can happen is that the other services crash and restart.

However if I now do `systemctl start postgresql` PostgreSQL will be started and eventually all dependent services will restart and work as expected.

In case they use `require` all services got stopped. I only issued a `systemctl stop postgresql` command but it implicitly also stopped other services without my consent. If I now start postgres again, only it will be started. All other services will still be down and won’t start again if not told so.

This means if I don’t know what I am doing, requires will leave me with a degraded system without my knowledge. While without `requires` everything will do just how it is expected.

Yes, `systemctl stop postgresql` will notice about the other services being stopped. This can however be missed or the command could also be called in script which will also ignore the notice.

This also applies to restarts. So if I do a simple `systemctl restart postgresql` all dependent services will be stopped, but not started again (this only happens with `PartOf`).

Then there is the problem the other way around. I consider PostgreSQL as a critical service and gitea and others as lesser important services. With requires other services gain power over the state of PostgreSQL. If I deliberately turn off postgres, starting any of the other services will start it again. This especially gave me a lot of headaches in the past. Services might be started for a ton of different reasons (see my previous comments) and their start will restart postgresql while I am in the middle of an upgrade oder recovery. So not having any require/want dependencies on postgres is way safer and won’t nullify my guarantee that it will be off if I want to be.

In the end I want to have full control over my system. If everything is done automatically, the existing `wantedBy` and `after` clauses handle everything correctly. If I am doing manual work, I want every command to do the one thing it is expected to do and I don’t want any side effects that are neither foreseen nor can be turned off.

I also want to be clear, that `requires` did not fix any problem. If I understand @happysalada’s original PR correctly, then everything was handled by the automatic restart and this just happened once during a system upgrade. We don’t know why it happened but it wasn’t a real problem after all. It could be that postgres did upgrades and was not ready yet or maybe the network interfaces got reset as well during the upgrade and that was the actual problem. The assumption that `requires` waits for the service to be fully started and `after` does not, is wrong. But this assumption was the reason for this change.

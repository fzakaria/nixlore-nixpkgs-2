From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: requires database"
Date: Wed, 14 Jun 2023 13:13:04 +0000
Message-ID: <237544.c1591186353@nixpkgs.nixlore.dev>
In-Reply-To: <237544@nixpkgs.nixlore.dev>
References: <237544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237544#issuecomment-1591186353
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, after looking at the code it should be fine to set `requires = ` if `cfg.database.createDatabase` is `true`.

If you still have a special-case then, that's alright, but we cannot support every single case anyways. In other words, you're supposed to use `mkForce` then (that's why we have it).

> In this case wants or requisite might still be better suited. I however think that there should not be inter service dependencies like that

The feature was exactly designed for that use-case and `wants` doesn't care about the `stop` case (i.e. I want to stop my db for maintenance -> all services using this db should also be stopped).

> "requires" doesn't prevent a failure of gitea if postgres takes time to restart.

If I understand your comment correctly, then this is not the case. You had an error without `requires`.

Because `requires` ensures that the startup of a service (in conjunction with `after`) is delayed until the other service is fully started up. In the case of postgresql we have `Type = notify`. That means that postgresql can notify systemd on its own when it's ready, i.e. when it can accept new connections.

This is probably not the case for other services using `Type = simple` because these are considered "fully started up" when the ExecStart= was executed.

I exclusively referred to the case where the dependency between $service and postgresql.service is configured correctly with after/requires.

> Based on this I would personally add it behind an optional flag.

I doubt that adding yet another small flag will be useful.

As stated above in this comment, you can override the behavior without yet another option (`mkForce`) and using `cfg.database.createLocally &&  usePostgresql` rathern than `usePostgresql` as condition for requiring `postgresql.service` should be sufficient -> no need for another option.

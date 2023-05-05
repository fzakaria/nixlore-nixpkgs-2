From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: refactor database.createLocally
Date: Fri, 05 May 2023 22:12:14 +0000
Message-ID: <229159.c1536841858@nixpkgs.nixlore.dev>
In-Reply-To: <229159@nixpkgs.nixlore.dev>
References: <229159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229159#issuecomment-1536841858
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback!

> even though I clearly specified in my config that I have an external database. Additionally, the only source where this is clearly documented is the changelog of 23.05 (the nextcloud.md doesn't explicitly cover the case of an external host as database) and I don't expect anyone to read release-notes from the past.

If you have an external database, it is using password auth (thus have `cfg.config.dbpassFile != null`). This, together with `cfg.database.createLocally == true` (the new default), will get you an assertion that IMO is informative enough for people to migrate; it won't let you apply that config until you explicitly set `createLocally` to `false` or unset your `dbpassFile` (to use a local db).

```
Using `services.nextcloud.database.createLocally` (that now defaults to true)
with database password authentication is no longer supported.

If you use an external database (or want to use password auth for any other
reason), set `services.nextcloud.database.createLocally` to `false`. The
database won't be managed for you (use `services.mysql` if you want to set it
up).

If you want this module to manage your nextcloud database for you, unset
`services.nextcloud.config.dbpassFile` and `services.nextcloud.config.dbhost`
to use socket authentication instead of password.
```


Perhaps we could default `createLocally` to `true` only if `stateVersion >= 23.05`? That way people with existing setups pointing to external database won't be affected at all (won't even get the assertion).

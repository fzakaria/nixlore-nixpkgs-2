From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: refactor database.createLocally
Date: Fri, 05 May 2023 22:50:43 +0000
Message-ID: <229159.c1536867484@nixpkgs.nixlore.dev>
In-Reply-To: <229159@nixpkgs.nixlore.dev>
References: <229159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229159#issuecomment-1536867484
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The possible states and migration paths I can see as of now:

- Uses socket auth with an explicitly configured database (my case):
  - Nothing changes, the `createLocally` will set the same config they already have set.
- Uses password auth with an explicitly configured local database:
  - Will get the assertion. Can decide between migrating to socket (unsetting `dbpassFile` and `dbhost`), or continue using their password auth (by setting `createLocally` to `false`).
- Uses password auth with an external database:
  - Will get the assertion. Will flip `createLocally` to `false` to explicitly say they don't want a database.
- Uses password auth with `createLocally`:
  - Will get the assertion. Can decide between migrating to socket (unsetting `dbpassFile` and `dbhost`), or continue using password auth, in this case, they will have to explicitly configure their database and password now.
- Uses an external database through TCP but somehow has `dbpassFile == null`:
  - Their nextcloud will continue to use the external database, but they will also have a local database created.
  - I'm not sure how to even avoid this case. Can we only enable `createLocally` if `dbhost` is unset? I don't think we can, as it would create a circular dependency.
  - Possible mitigations seem to be:
    - Assert that when `createLocally = true` `dbhost` is not the default value; that way they will get the assertion and will set `createLocally = false` to keep using their unprotected database; or
    - Only default `createLocally` to true if `stateVersion >= 23.05`

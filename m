From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Thu, 15 Jun 2023 11:08:48 +0000
Message-ID: <236295.c1592843158@nixpkgs.nixlore.dev>
In-Reply-To: <236295@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#issuecomment-1592843158
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada yes, the URL works fine, however I'd assume when using `database.createLocally = true` I wouldn't have to specify it, but when I don't - i get this: `lemmy_server[6034]: thread 'main' panicked at 'Error connecting to postgres://lemmy:password@/run/postgresql:5432/lemmy', crates/db_schema/src/utils.rs:161:56` as it's reading the database connection stuff from the .rjson config file, which by default has this for the database:
```json
{
  "database": {
    "database": "lemmy",
    "host": "/run/postgresql",
    "pool_size": 5,
    "port": 5432,
    "user": "lemmy"
  },
}
```
(it does not work).
I feel like https://github.com/CobaltCause/nixpkgs/blob/a3527512d7a9fbad6a20aab6eacfcae101028757/nixos/modules/services/web-apps/lemmy.nix#L207 should be more like `LEMMY_DATABASE_URL = if cfg.database.uri != null then cfg.database.uri else (mkIf (cfg.database.createLocally) "postgres:///lemmy?host=/run/postgresql&user=lemmy");` (this might not be valid, I'm typing this to just express my logic)

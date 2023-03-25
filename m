From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: implement opt-in JIT support
Date: Sat, 25 Mar 2023 12:23:10 +0000
Message-ID: <221851.c1483810964@nixpkgs.nixlore.dev>
In-Reply-To: <221851@nixpkgs.nixlore.dev>
References: <221851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221851#issuecomment-1483810964
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @K900 thanks again, excellent find, fixed that (and updated the tests to make sure we don't regress to the previous case). @SuperSandro2000 I applied one of your suggestions as it might save us a few rebuilds (I guess we can re-target against `master` then, right @RaitoBezarius ?), thanks! Left a comment regarding the other.

By running `nixpkgs-review` on this PR on x86_64-linux (with probably more cache than other people):

```
234 packages added: postgresql_jit.*
79 packages updated:
age age cstore_fdw-unstable cstore_fdw-unstable glom jsonb_deep_sum-unstable jsonb_deep_sum-unstable nixos-install-tools nominatim periods periods pg-safeupdate pg-safeupdate pgaudit pgaudit pgroonga pgroonga pgrouting pgrouting pgtap pgtap pgvector pgvector pg_auto_failover pg_auto_failover pg_bigm pg_bigm pg_cron pg_cron pg_ed25519 pg_ed25519 pg_hint_plan pg_hint_plan pg_hll pg_hll pg_ivm pg_ivm pg_partman pg_partman pg_rational pg_rational pg_relusage pg_relusage pg_repack pg_repack pg_similarity pg_similarity pg_topn pg_topn pipelinedb pipelinedb plpgsql_check plpgsql_check plr plr plv8 plv8 postgis postgis postgresql postgresql repmgr repmgr rum rum smlar-unstable smlar-unstable tds_fdw-unstable tds_fdw-unstable temporal_tables-unstable temporal_tables-unstable timescaledb timescaledb timescaledb_toolkit timescaledb_toolkit tsearch-extras tsearch-extras wal2json wal2json
```

Therefore, I do agree that we can retarget master again given the reasonable amount of rebuilds.

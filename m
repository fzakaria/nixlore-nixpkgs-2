From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible: 1.4.4 -> 2.0.0
Date: Wed, 06 Nov 2024 04:45:50 +0000
Message-ID: <253687.c2458716721@nixpkgs.nixlore.dev>
In-Reply-To: <253687@nixpkgs.nixlore.dev>
References: <253687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253687#issuecomment-2458716721
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrade should have been mentioned in the release notes of `nixos-23.11`

> * [ ]  (Package updates) Added a release notes entry if the change is major or breaking

because the upstream release notes point out https://github.com/plausible/analytics/releases/tag/v2.0.0

>    ⚠️ ⚠️ ⚠️
>
>    Upgrading to v2.0 requires performing a data migration.
>    Please read these notes until the end before deploying `v2.0.0`
>
> ...
>
> `bin/plausible rpc Plausible.DataMigration.NumericIDs.run`

Any user form whom NixOS >= 23.11 upgraded Plausible automatically, will have their historical data (before the upgrade) hidden from Plausible.

Thus I came to day to my upgraded Plausible and found it empty:

![image](https://github.com/user-attachments/assets/bfaf928c-3bd4-484f-b4eb-c9a1de9ddcee)

The upgrade they require (`plausible rpc Plausible.DataMigration.NumericIDs.run`) is not automatically run by NixOS's existing migration scripts.

(This is of course not a complaint -- missing a changelog note can happen -- but still posting it here so that anybody can find the problem and solve it.)

## Migration steps

After a couple hours, I managed to get the migration working.

A big problem was that this migration (the `plausible rpc` part) needs `epmd` connection; this required

* starting `plausible` manually with `RELEASE_DISTRIBUTION=sname` instead of the usual `RELEASE_DISTRIBUTION=none` that NixOS uses and that Plausible recommends
* some weird stuff going on with the connection to epmd being tried via connection to `127.0.0.2` (note with a `.2`) which fails
  * my solution below works around that by forwarding it to `127.0.0.1` using `socat`

### Full solution walkthrough notes

Please read carefully; I sanitised the hostname to `example.com` and also used a temporary `RELEASE_COOKIE=this_is_some_random_string_I_generated_for_this_migration_i59RmTjXXl221FcS8GtQ` but it should be OK to use that even for your own script since it's one-off and hopefully firewalled; otherwise change it to another random string.
```sh
Task: run `Plausible.DataMigration.NumericIDs.run`.

systemctl cat plausible.service | cat
cat /nix/store/469sn5p0sxyygaz8c9k1z28a95ip1l7j-unit-script-plausible-start/bin/plausible-start

# Add permissions to secrets files because we don't have systemd making them available via `LoadCredential=` when we start plausible manually.
# These are undone at the end.
chgrp plausible /etc/plausible-admin-user-password-file
chmod g+r /etc/plausible-admin-user-password-file
chgrp plausible /etc/plausible-secret-keybase-file
chmod g+r /etc/plausible-secret-keybase-file


# We need to run plausible with `RELEASE_DISTRIBUTION=sname` (NixOS default is `RELEASE_DISTRIBUTION=none`), otherwise `plausible rpc` will fail with `:nodedown`.

systemctl stop plausible

cd /var/lib/plausible && sudo -u plausible ADMIN_USER_EMAIL=admin@localhost ADMIN_USER_NAME=admin BASE_URL=https://plausible.example.com/ CLICKHOUSE_DATABASE_URL=http://localhost:8123/default DATABASE_NAME=plausible DATABASE_SOCKET_DIR=/run/postgresql DISABLE_REGISTRATION=true ERL_EPMD_ADDRESS=127.0.0.1 HOME=/var/lib/plausible LISTEN_IP=127.0.0.1 LOCALE_ARCHIVE=/nix/store/naa6s54b4hc55740lblbs9phv7xk317h-glibc-locales-2.39-52/lib/locale/locale-archive MAILER_EMAIL=hello@plausible.local PATH=/nix/store/q1c3i22k6ia68zafqx3kq49d99gdvysj-plausible-2.0.0/bin:/nix/store/bh872fz4y0ml2lqljwrkjiwinjzk6bl4-postgresql-14.12/bin:/nix/store/php4qidg2bxzmm79vpri025bqi0fa889-coreutils-9.5/bin:/nix/store/jjcsr5gs4qanf7ln5c6wgcq4sn75a978-findutils-4.9.0/bin:/nix/store/28gpmx3z6ss3znd7fhmrzmvk3x5lnfbk-gnugrep-3.11/bin:/nix/store/5zjms21vpxlkbc0qyl5pmj2sidfmzmd7-gnused-4.9/bin:/nix/store/xjiifrz7ha6s29gp0p0j3w0155phxmia-systemd-255.6/bin:/nix/store/q1c3i22k6ia68zafqx3kq49d99gdvysj-plausible-2.0.0/sbin:/nix/store/bh872fz4y0ml2lqljwrkjiwinjzk6bl4-postgresql-14.12/sbin:/nix/store/php4qidg2bxzmm79vpri025bqi0fa889-coreutils-9.5/sbin:/nix/store/jjcsr5gs4qanf7ln5c6wgcq4sn75a978-findutils-4.9.0/sbin:/nix/store/28gpmx3z6ss3znd7fhmrzmvk3x5lnfbk-gnugrep-3.11/sbin:/nix/store/5zjms21vpxlkbc0qyl5pmj2sidfmzmd7-gnused-4.9/sbin:/nix/store/xjiifrz7ha6s29gp0p0j3w0155phxmia-systemd-255.6/sbin PORT=8000 RELEASE_DISTRIBUTION=sname RELEASE_TMP=/var/lib/plausible/tmp SELFHOST=true SMTP_HOST_ADDR=localhost SMTP_HOST_PORT=25 SMTP_HOST_SSL_ENABLED=false SMTP_RETRIES=2 STORAGE_DIR=/var/lib/plausible/elixir_tzdata TZDIR=/nix/store/y6hmqbmbwq0rmx1fzix5c5jszla2pzmp-tzdata-2024a/share/zoneinfo bash -c 'export RELEASE_COOKIE=this_is_some_random_string_I_generated_for_this_migration_i59RmTjXXl221FcS8GtQ && export ADMIN_USER_PWD="$(< /etc/plausible-admin-user-password-file)" && export SECRET_KEY_BASE="$(< /etc/plausible-secret-keybase-file )" && export IP_GEOLOCATION_DB=/nix/store/zvz8m491y1lcwcw3mvz2jssrwqfzh7i9-dbip-country-lite-2024-05/share/dbip/dbip-country-lite.mmdb && /nix/store/q1c3i22k6ia68zafqx3kq49d99gdvysj-plausible-2.0.0/bin/plausible start'

# The above runs the server.
# In another terminal:

cd /var/lib/plausible && sudo -u plausible ADMIN_USER_EMAIL=admin@localhost ADMIN_USER_NAME=admin BASE_URL=https://plausible.example.com/ CLICKHOUSE_DATABASE_URL=http://localhost:8123/default DATABASE_NAME=plausible DATABASE_SOCKET_DIR=/run/postgresql DISABLE_REGISTRATION=true ERL_EPMD_ADDRESS=127.0.0.1 HOME=/var/lib/plausible LISTEN_IP=127.0.0.1 LOCALE_ARCHIVE=/nix/store/naa6s54b4hc55740lblbs9phv7xk317h-glibc-locales-2.39-52/lib/locale/locale-archive MAILER_EMAIL=hello@plausible.local PATH=/nix/store/q1c3i22k6ia68zafqx3kq49d99gdvysj-plausible-2.0.0/bin:/nix/store/bh872fz4y0ml2lqljwrkjiwinjzk6bl4-postgresql-14.12/bin:/nix/store/php4qidg2bxzmm79vpri025bqi0fa889-coreutils-9.5/bin:/nix/store/jjcsr5gs4qanf7ln5c6wgcq4sn75a978-findutils-4.9.0/bin:/nix/store/28gpmx3z6ss3znd7fhmrzmvk3x5lnfbk-gnugrep-3.11/bin:/nix/store/5zjms21vpxlkbc0qyl5pmj2sidfmzmd7-gnused-4.9/bin:/nix/store/xjiifrz7ha6s29gp0p0j3w0155phxmia-systemd-255.6/bin:/nix/store/q1c3i22k6ia68zafqx3kq49d99gdvysj-plausible-2.0.0/sbin:/nix/store/bh872fz4y0ml2lqljwrkjiwinjzk6bl4-postgresql-14.12/sbin:/nix/store/php4qidg2bxzmm79vpri025bqi0fa889-coreutils-9.5/sbin:/nix/store/jjcsr5gs4qanf7ln5c6wgcq4sn75a978-findutils-4.9.0/sbin:/nix/store/28gpmx3z6ss3znd7fhmrzmvk3x5lnfbk-gnugrep-3.11/sbin:/nix/store/5zjms21vpxlkbc0qyl5pmj2sidfmzmd7-gnused-4.9/sbin:/nix/store/xjiifrz7ha6s29gp0p0j3w0155phxmia-systemd-255.6/sbin PORT=8000 RELEASE_DISTRIBUTION=sname RELEASE_TMP=/var/lib/plausible/tmp SELFHOST=true SMTP_HOST_ADDR=localhost SMTP_HOST_PORT=25 SMTP_HOST_SSL_ENABLED=false SMTP_RETRIES=2 STORAGE_DIR=/var/lib/plausible/elixir_tzdata TZDIR=/nix/store/y6hmqbmbwq0rmx1fzix5c5jszla2pzmp-tzdata-2024a/share/zoneinfo bash -c 'export RELEASE_COOKIE=this_is_some_random_string_I_generated_for_this_migration_i59RmTjXXl221FcS8GtQ && export ADMIN_USER_PWD="$(< /etc/plausible-admin-user-password-file)" && export SECRET_KEY_BASE="$(< /etc/plausible-secret-keybase-file )" && /nix/store/q1c3i22k6ia68zafqx3kq49d99gdvysj-plausible-2.0.0/bin/plausible rpc Plausible.DataMigration.NumericIDs.run'

# Got this problem:
#     --rpc-eval : RPC failed with reason :nodedown
#   https://github.com/plausible/analytics/discussions/2896#discussioncomment-5986941
#   So I removed `RELEASE_DISTRIBUTION=none` from the env vars above (it is is set in the NixOS service env vars).
#   Didn't help.
#   Found:
#   https://github.com/plausible/analytics/discussions/3011#discussioncomment-6279619
#   Doesn't help.
#   In `strace` of the `plausible rpc` invocation I find:
#       connect(20<socket:[123503]>, {sa_family=AF_INET, sin_port=htons(4369), sin_addr=inet_addr("127.0.0.2")}, 16) = -1 EINPROGRESS (Operation now in progress)
#       getsockopt(20<socket:[123503]>, SOL_SOCKET, SO_ERROR,  <unfinished ...>
#       <... getsockopt resumed>[ECONNREFUSED], [4]) = 0
#   Where does `127.0.0.2` come from?
#   epmd is listening on `127.0.0.1`.
#   Indeed `nc 127.0.0.2 4369 -v` fails and `nc 127.0.0.1 4369 -v` succeeds.
#   _I suspect it's because `/etc/hosts` contains
#       127.0.0.1 localhost
#       ::1 localhost
#       127.0.0.2 my-analytics-1
#   So I proxy it with `socat`:
#       nix-store -r /nix/store/w43siwbi00yx7rm9aj45cah40i99hks7-socat-1.8.0.0
#       /nix/store/w43siwbi00yx7rm9aj45cah40i99hks7-socat-1.8.0.0/bin/socat TCP4-LISTEN:4369,fork,reuseaddr,bind=127.0.0.2 TCP:127.0.0.1:4369
#   With that running, the above `plausible rpc` command succeeds.
#
# WARNING:
#   The `plausible rpc` migration script seems to execute:
#       Running drop-events-v2
#         -> Query: DROP TABLE IF EXISTS events_v2  SYNC
#
#       The table contains 1039 rows. Execute? [y/N]: y
#   (and asks you whether to proceed).
#   If you say `y` here, I suspect it deletes all Plausible data that has been recorded since the upgrade to 2.0.0.
#   So if you upgraded to 2.0.0 a long time ago (e.g. because NixOS upgraded it for you), I suspect you'll need to choose here between losing all your old data and losing all your new data.
#   I'm not sure what happens if you say `N`, whether it merges the data together or fails.

```
Upgrade output (read especially the questions in the beginning:
```
    check-replicas Done!

------------------------------------------------------------------------------
    list-partitions Done!

------------------------------------------------------------------------------
Got the following migration settings:

  - max_threads: 16
  - table_settings: SETTINGS index_granularity = 8192
  - db url: http://localhost:8123/default
  - cluster?: false
  - partitions to do: ["202107", "202108", "202109", "202110", "202111", "202112", "202201", "202202",
 "202203", "202204", "202205", "202206", "202207", "202208", "202209", "202210",
 "202211", "202212", "202301", "202302", "202303", "202304", "202305", "202306",
 "202307", "202308", "202311", "202312", "202401", "202402", "202403", "202404",
 "202405", "202406", "202407", "202408", "202409", "202410", "202411"]
  - start from: 202107
  - stop at: 

Running drop-events-v2
  -> Query: DROP TABLE IF EXISTS events_v2  SYNC

The table contains 1039 rows. Execute? [y/N]: y
    drop-events-v2 Done!

------------------------------------------------------------------------------
Running drop-sessions-v2
  -> Query: DROP TABLE IF EXISTS sessions_v2  SYNC

The table contains 103 rows. Execute? [y/N]: y
    drop-sessions-v2 Done!

------------------------------------------------------------------------------
Running drop-tmp-events-v2
  -> Query: DROP TABLE IF EXISTS tmp_events_v2 SYNC

Execute? [Y/n]: y
    drop-tmp-events-v2 Done!

------------------------------------------------------------------------------
Running drop-tmp-sessions-v2
  -> Query: DROP TABLE IF EXISTS tmp_sessions_v2 SYNC

Execute? [Y/n]: y
    drop-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
Running drop-domains-lookup
  -> Query: DROP TABLE IF EXISTS domains_lookup SYNC;

Execute? [Y/n]: y
    drop-domains-lookup Done!

------------------------------------------------------------------------------
Running create-events-v2
  -> Query: CREATE TABLE IF NOT EXISTS events_v2 
(
    `timestamp` DateTime CODEC(Delta(4), LZ4),
    `name` LowCardinality(String),
    `site_id` UInt64,
    `user_id` UInt64,
    `session_id` UInt64,
    `hostname` String,
    `pathname` String CODEC(ZSTD(3)),
    `referrer` String,
    `referrer_source` String,
    `country_code` FixedString(2),
    `screen_size` LowCardinality(String),
    `operating_system` LowCardinality(String),
    `browser` LowCardinality(String),
    `utm_medium` String,
    `utm_source` String,
    `utm_campaign` String,
    `meta.key` Array(String),
    `meta.value` Array(String),
    `browser_version` LowCardinality(String),
    `operating_system_version` LowCardinality(String),
    `subdivision1_code` LowCardinality(String),
    `subdivision2_code` LowCardinality(String),
    `city_geoname_id` UInt32,
    `utm_content` String,
    `utm_term` String,
    `transferred_from` String
)

ENGINE = MergeTree()

PARTITION BY toYYYYMM(timestamp)
PRIMARY KEY (site_id, toDate(timestamp), name, user_id)
ORDER BY (site_id, toDate(timestamp), name, user_id, timestamp)
SAMPLE BY user_id
SETTINGS index_granularity = 8192

Execute? [Y/n]: 
    create-events-v2 Done!

------------------------------------------------------------------------------
Running create-sessions-v2
  -> Query: CREATE TABLE IF NOT EXISTS sessions_v2 
(
    `session_id` UInt64,
    `sign` Int8,
    `site_id` UInt64,
    `user_id` UInt64,
    `hostname` String,
    `timestamp` DateTime CODEC(DoubleDelta, LZ4),
    `start` DateTime CODEC(DoubleDelta, LZ4),
    `is_bounce` UInt8,
    `entry_page` String,
    `exit_page` String,
    `pageviews` Int32,
    `events` Int32,
    `duration` UInt32,
    `referrer` String,
    `referrer_source` String,
    `country_code` LowCardinality(FixedString(2)),
    `screen_size` LowCardinality(String),
    `operating_system` LowCardinality(String),
    `browser` LowCardinality(String),
    `utm_medium` String,
    `utm_source` String,
    `utm_campaign` String,
    `browser_version` LowCardinality(String),
    `operating_system_version` LowCardinality(String),
    `subdivision1_code` LowCardinality(String),
    `subdivision2_code` LowCardinality(String),
    `city_geoname_id` UInt32,
    `utm_content` String,
    `utm_term` String,
    `transferred_from` String,
    `entry_meta.key` Array(String),
    `entry_meta.value` Array(String)
)

ENGINE = CollapsingMergeTree(sign)

PARTITION BY toYYYYMM(start)
PRIMARY KEY (site_id, toDate(start), user_id, session_id)
ORDER BY (site_id, toDate(start), user_id, session_id)
SAMPLE BY user_id
SETTINGS index_granularity = 8192

Execute? [Y/n]: 
    create-sessions-v2 Done!

------------------------------------------------------------------------------
Running create-tmp-events-v2
  -> Query: CREATE TABLE IF NOT EXISTS
    tmp_events_v2 AS events_v2 ENGINE = MergeTree()
    ORDER BY (site_id, toDate(timestamp), name, user_id, timestamp)
    PRIMARY KEY (site_id, toDate(timestamp), name, user_id)
    PARTITION BY toYYYYMM(timestamp)
    SETTINGS index_granularity = 8192

Execute? [Y/n]: y
    create-tmp-events-v2 Done!

------------------------------------------------------------------------------
Running create-tmp-sessions-v2
  -> Query: CREATE TABLE IF NOT EXISTS
    tmp_sessions_v2 AS sessions_v2 ENGINE = CollapsingMergeTree(sign)
    PARTITION BY toYYYYMM(start)
    PRIMARY KEY (site_id, toDate(start), user_id, session_id)
    ORDER BY (site_id, toDate(start), user_id, session_id)
    SETTINGS index_granularity = 8192

Execute? [Y/n]: y
    create-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
Running create-domains-lookup
  -> Query: CREATE TABLE IF NOT EXISTS domains_lookup(site_id UInt64, domain String) ENGINE Memory;

Execute? [Y/n]: y
    create-domains-lookup Done!

------------------------------------------------------------------------------
Populate domains-lookup with postgres sites [Y/n]: y
Start migration? (starting from partition: 202107) [Y/n]: y
start.. 2024-11-06 03:04:35.707406Z
Run partition: 202107? [Y/n]: y
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202107 took 2 seconds
Run partition: 202108? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202108 took 4 seconds
Run partition: 202109? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202109 took 0 seconds
Run partition: 202110? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202110 took 1 seconds
Run partition: 202111? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202111 took 0 seconds
Run partition: 202112? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202112 took 0 seconds
Run partition: 202201? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202201 took 0 seconds
Run partition: 202202? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202202 took 0 seconds
Run partition: 202203? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202203 took 0 seconds
Run partition: 202204? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202204 took 0 seconds
Run partition: 202205? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202205 took 1 seconds
Run partition: 202206? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202206 took 0 seconds
Run partition: 202207? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202207 took 0 seconds
Run partition: 202208? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202208 took 9 seconds
Run partition: 202209? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202209 took 0 seconds
Run partition: 202210? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202210 took 0 seconds
Run partition: 202211? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202211 took 0 seconds
Run partition: 202212? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202212 took 0 seconds
Run partition: 202301? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202301 took 0 seconds
Run partition: 202302? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202302 took 0 seconds
Run partition: 202303? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202303 took 0 seconds
Run partition: 202304? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202304 took 0 seconds
Run partition: 202305? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202305 took 0 seconds
Run partition: 202306? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202306 took 0 seconds
Run partition: 202307? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202307 took 0 seconds
Run partition: 202308? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202308 took 0 seconds
Run partition: 202311? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202311 took 1 seconds
Run partition: 202312? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202312 took 1 seconds
Run partition: 202401? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202401 took 0 seconds
Run partition: 202402? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202402 took 1 seconds
Run partition: 202403? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202403 took 0 seconds
Run partition: 202404? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202404 took 1 seconds
Run partition: 202405? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202405 took 0 seconds
Run partition: 202406? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202406 took 1 seconds
Run partition: 202407? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202407 took 0 seconds
Run partition: 202408? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202408 took 1 seconds
Run partition: 202409? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202409 took 1 seconds
Run partition: 202410? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202410 took 1 seconds
Run partition: 202411? [Y/n]: 
    insert-into-tmp-events-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-events-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-events-v2 Done!

------------------------------------------------------------------------------
    insert-into-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    attach-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
    truncate-tmp-sessions-v2 Done!

------------------------------------------------------------------------------
202411 took 0 seconds
end.. 2024-11-06 03:05:24.328671Z
```
Problem:

* Ater refreshing Plausible I can now see old data in the "Last 12 months" view, but "All time" and "Custom range" make it impossible to get further back than today.
  Filed as:
  * https://github.com/plausible/analytics/issues/4779

Cleanup:
```
chgrp root /etc/plausible-admin-user-password-file
chmod g-r /etc/plausible-admin-user-password-file
chgrp root /etc/plausible-secret-keybase-file
chmod g-r /etc/plausible-secret-keybase-file
```
Also note that when you start plausible manually, an `epmd` lingers, having backgrounded itself into your user's session (that feels like pretty ugly design!); kill it with `kill` or `htop` or similar. On NixOS you can also see it in `systemctl status`.

From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plausible: clickhouse database gets very big
Date: Thu, 20 Oct 2022 14:27:06 +0000
Message-ID: <196935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196935
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After running plausible analytics for about 1 month, with very limited visits, the /var/lib/clickhouse directory grew to 15GB. It seems to be caused by the query log that’s enabled by default:

```
┌─table───────────────────┬─size───────┬───min_date─┬───max_date─┐
│ sessions                │ 59.48 KiB  │ 1970-01-01 │ 1970-01-01 │
│ events                  │ 51.25 KiB  │ 1970-01-01 │ 1970-01-01 │
│ metric_log              │ 885.75 MiB │ 2022-07-20 │ 2022-10-20 │
│ trace_log               │ 3.41 MiB   │ 2022-07-20 │ 2022-10-20 │
│ query_thread_log        │ 4.64 GiB   │ 2022-07-20 │ 2022-10-20 │
│ query_log               │ 6.02 GiB   │ 2022-07-20 │ 2022-10-20 │
│ asynchronous_metric_log │ 2.48 GiB   │ 2022-07-20 │ 2022-10-20 │
└─────────────────────────┴────────────┴────────────┴────────────┘
```

As you can see, the logs tables are about 15GiB big, with `query_log` containing 79’821’048 rows.

This coud be fixed by changing the clickhouse defaults so that it doesn’t log every query (eg. by setting [log_queries_min_query_duration_ms](https://clickhouse.com/docs/en/operations/settings/settings#settings-log-queries-min-query-duration-ms), or by disabling query logging altogether. I guess this fixed shourd be applied to the `clickhouse` package, not `plausible`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable the plausible service
2. Wait a few days
3. Run `du -sh /var/lib/clickhouse`

### Expected behavior
The database doesn’t take all the disk space.

### Notify maintainers
@Ma27 @orivej 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.126, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196935

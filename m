From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prometheus check phase failure on nixos
Date: Wed, 21 Jul 2021 12:21:42 +0000
Message-ID: <130932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130932
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using prometheus on latest nixpkgs I have the following failure

```
remote: error: builder for '/nix/store/74vqgdsrpqk2bilmra8kk8kzz3rp55l3-prometheus-2.27.1.drv' failed with exit code 1;
remote:        last 10 log lines:
remote:        >     --- PASS: TestQueryLog/rule_queries,_[::1]:15000 (12.52s)
remote:        >     --- PASS: TestQueryLog/api_queries,_[::1]:15000,_enabled_at_start,_with_prefix_/foobar (0.56s)
remote:        >     --- PASS: TestQueryLog/console_queries,_[::1]:15000,_enabled_at_start,_with_prefix_/foobar (0.54s)
remote:        >     --- SKIP: TestQueryLog/rule_queries,_[::1]:15000,_enabled_at_start,_with_prefix_/foobar (0.00s)
remote:        >     --- PASS: TestQueryLog/api_queries,_[::1]:15000,_with_prefix_/foobar (0.52s)
remote:        >     --- PASS: TestQueryLog/console_queries,_[::1]:15000,_with_prefix_/foobar (0.51s)
remote:        >     --- SKIP: TestQueryLog/rule_queries,_[::1]:15000,_with_prefix_/foobar (0.00s)
remote:        > FAIL
remote:        > FAIL        github.com/prometheus/prometheus/cmd/prometheus 55.116s
remote:        > FAIL
remote:        For full logs, run 'nix log /nix/store/74vqgdsrpqk2bilmra8kk8kzz3rp55l3-prometheus-2.27.1.drv'.
```




**Notify maintainers**
@benley @fpletz @globin @willibutz @Frostman
**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.32, NixOS, 21.11.20210716.6d049fc (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos-21.05pre281004.3d1a7716d7f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
(I'm using flakes though on the latest unstable)

Let me know if you need more informations

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130932

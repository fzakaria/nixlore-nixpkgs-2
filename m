From: "KaiLemke" <KaiLemke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dgraph-alpha.service is broken
Date: Sat, 14 Jan 2023 19:16:07 +0000
Message-ID: <210746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210746
X-GitHub-Login: KaiLemke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Setting up `dgraph` using the options `services.dgraph.*` results in a functioning `dgraph-zero.service` and a broken `dgraph-alpha.service`.

It seems to me `dgraph` is complaining about having the `acl` flag which is not available / appliacble for the  OSS version.
But the flag is not set nor are there setting or variables for ACLs.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `sudo nixos-container create dgraph --flake 'gitlab:dgrow/dgraph.nix/5821e5bd78a39b09a5840e2877e6dbb0b5d6f398#container'`
2. Run `sudo nixos-container start dgraph`
3. Run `sudo nixos-container root-login dgraph`
4. Inspect dgraph-zero.service and dgraph-alpha.service

I also tried without `services.settings` and `services.dgraph.*.host` and explicitly setting `--acl ""` without effect.

### Expected behavior
`dgraph-alpha.service` starts - at least if the only setting is `services.dgraph.enable`.

### Screenshots
```
│[root@nixos:~]# systemctl status dgraph-alpha.service --no-pager                                                                                                            │
│× dgraph-alpha.service - Dgraph native GraphQL database with a graph backend. Alpha serves data                                                                             │
│     Loaded: loaded (/etc/systemd/system/dgraph-alpha.service; enabled; preset: enabled)                                                                                    │
│     Active: failed (Result: exit-code) since Sat 2023-01-14 15:50:15 CET; 2min 0s ago                                                                                      │
│   Duration: 1.680s                                                                                                                                                         │
│    Process: 547 ExecStart=/nix/store/ap20fmyxk9yw2xp1m4w4cdx1wyan7w6m-dgraph/bin/dgraph alpha --config /nix/store/60mj6qdggdyvymmjnfcvl5f2wzzgbr95-config.json --my 0.0.0.0│
│:7080 --zero 0.0.0.0:5080 (code=exited, status=1/FAILURE)                                                                                                                   │
│   Main PID: 547 (code=exited, status=1/FAILURE)                                                                                                                            │
│        CPU: 1.697s                                                                                                                                                         │
│                                                                                                                                                                            │
│Jan 14 15:50:15 nixos systemd[1]: dgraph-alpha.service: Scheduled restart job, restart counter is at 5.                                                                     │
│Jan 14 15:50:15 nixos systemd[1]: Stopped Dgraph native GraphQL database with a graph backend. Alpha serves data.                                                           │
│Jan 14 15:50:15 nixos systemd[1]: dgraph-alpha.service: Consumed 1.697s CPU time.                                                                                           │
│Jan 14 15:50:15 nixos systemd[1]: dgraph-alpha.service: Start request repeated too quickly.                                                                                 │
│Jan 14 15:50:15 nixos systemd[1]: dgraph-alpha.service: Failed with result 'exit-code'.                                                                                     │
│Jan 14 15:50:15 nixos systemd[1]: Failed to start Dgraph native GraphQL database with a graph backend. Al…es data.                                                          │
│Hint: Some lines were ellipsized, use -l to show in full.                                                                                                                   │
│                                                                                                                                                                            │
│[root@nixos:~]# /nix/store/ap20fmyxk9yw2xp1m4w4cdx1wyan7w6m-dgraph/bin/dgraph alpha --config /nix/store/60mj6qdggdyvymmjnfcvl5f2wzzgbr95-config.json --my 0.0.0.0:7080 --zer│
│o 0.0.0.0:5080                                                                                                                                                              │
│[Sentry] 2023/01/14 15:52:37 Integration installed: ContextifyFrames                                                                                                        │
│[Sentry] 2023/01/14 15:52:37 Integration installed: Environment                                                                                                             │
│[Sentry] 2023/01/14 15:52:37 Integration installed: Modules                                                                                                                 │
│[Sentry] 2023/01/14 15:52:37 Integration installed: IgnoreErrors                                                                                                            │
│[Sentry] 2023/01/14 15:52:38 Integration installed: ContextifyFrames                                                                                                        │
│[Sentry] 2023/01/14 15:52:38 Integration installed: Environment                                                                                                             │
│[Sentry] 2023/01/14 15:52:38 Integration installed: Modules                                                                                                                 │
│[Sentry] 2023/01/14 15:52:38 Integration installed: IgnoreErrors                                                                                                            │
│I0114 15:52:38.553426     613 sentry_integration.go:48] This instance of Dgraph will send anonymous reports of panics back to Dgraph Labs via Sentry. No confidential inform│
│ation is sent. These reports help improve Dgraph. To opt-out, restart your instance with the --telemetry "sentry=false;" flag. For more info, see https://dgraph.io/docs/how│
│to/#data-handling.                                                                                                                                                          │
│[Sentry] 2023/01/14 15:52:38 Sending fatal event [ca69f68c038242bcb50bbc63fc3a554f] to o318308.ingest.sentry.io project: 1805390                                            │
│2023/01/14 15:52:38 flags: acl / encryption is an enterprise-only feature                                                                                                   │
│                                                                                                                                                                            │
│github.com/dgraph-io/dgraph/x.Check                                                                                                                                         │
│        github.com/dgraph-io/dgraph/x/error.go:42                                                                                                                           │
│github.com/dgraph-io/dgraph/dgraph/cmd/alpha.run                                                                                                                            │
│        github.com/dgraph-io/dgraph/dgraph/cmd/alpha/run.go:659                                                                                                             │
│github.com/dgraph-io/dgraph/dgraph/cmd/alpha.init.0.func1                                                                                                                   │
│        github.com/dgraph-io/dgraph/dgraph/cmd/alpha/run.go:95                                                                                                              │
│github.com/spf13/cobra.(*Command).execute                                                                                                                                   │
│        github.com/spf13/cobra@v0.0.5/command.go:830                                                                                                                        │
│github.com/spf13/cobra.(*Command).ExecuteC                                                                                                                                  │
│        github.com/spf13/cobra@v0.0.5/command.go:914                                                                                                                        │
│github.com/spf13/cobra.(*Command).Execute                                                                                                                                   │
│        github.com/spf13/cobra@v0.0.5/command.go:864                                                                                                                        │
│github.com/dgraph-io/dgraph/dgraph/cmd.Execute                                                                                                                              │
│        github.com/dgraph-io/dgraph/dgraph/cmd/root.go:78                                                                                                                   │
│main.main                                                                                                                                                                   │
│        github.com/dgraph-io/dgraph/dgraph/main.go:99                                                                                                                       │
│runtime.main                                                                                                                                                                │
│        runtime/proc.go:250                                                                                                                                                 │
│runtime.goexit                                                                                                                                                              │
│        runtime/asm_amd64.s:1594                                                                                                                                            │
│                                                                                                                                                                            │
│[root@nixos:~]# cat /nix/store/nix/store/60mj6qdggdyvymmjnfcvl5f2wzzgbr95-config.json                                                                                       │
│cat: /nix/store/nix/store/60mj6qdggdyvymmjnfcvl5f2wzzgbr95-config.json: No such file or directory                                                                           │
│                                                                                                                                                                            │
│[root@nixos:~]# cat /nix/store/60mj6qdggdyvymmjnfcvl5f2wzzgbr95-config.json                                                                                                 │
│{                                                                                                                                                                           │
│  "badger": {                                                                                                                                                               │
│    "compression": "zstd:3"                                                                                                                                                 │
│  },                                                                                                                                                                        │
│  "security": {                                                                                                                                                             │
│    "whitelist": "127.0.0.1,localhost,10.233.1.1"                                                                                                                           │
│  }                                                                                                                                                                         │
│}                                                                                                                                                                           │
│                                                                                                                                                                            │
│[root@nixos:~]# /nix/store/ap20fmyxk9yw2xp1m4w4cdx1wyan7w6m-dgraph/bin/dgraph version                                                                                       │
│Dgraph version   : 22.0.1-oss                                                                                                                                               │
│Dgraph codename  :                                                                                                                                                          │
│Dgraph SHA-256   : 6058f6b0803e2b6c4af2d7e276bf6b333b28ac5af954138a00ef42b903346228                                                                                         │
│Commit SHA-1     :                                                                                                                                                          │
│Commit timestamp :                                                                                                                                                          │
│Branch           :                                                                                                                                                          │
│Go version       : go1.19.4                                                                                                                                                 │
│jemalloc enabled : false                                                                                                                                                    │
│                                                                                                                                                                            │
│For Dgraph official documentation, visit https://dgraph.io/docs.                                                                                                            │
│For discussions about Dgraph     , visit https://discuss.dgraph.io.                                                                                                         │
│For fully-managed Dgraph Cloud   , visit https://dgraph.io/cloud.                                                                                                           │
```

### Notify maintainers

@sigma (package maintainer)
@happysalada (module maintainer)
@pennae (last module editor)

### Metadata
```
nix-info -m                                                                                                            01/14/2023 08:03:09 PM│
│error: getting status of '/home/kai/src/nixpkgs-mozilla/rust-overlay.nix': No such file or directory                                                                        │
│ - system: `0`                                                                                                                                                              │
│ - host os: `Linux 5.15.86, NixOS, 22.11 (Raccoon), 22.11.20230113.e285dd0`                                                                                                 │
│ - multi-user?: `no`                                                                                                                                                        │
│ - sandbox: `yes`                                                                                                                                                           │
│ - version: `nix-env (Nix) 2.11.1`                                                                                                                                          │
│ - channels(root): `"home-manager-22.05.tar.gz, home-manager-21.11-21.11.tar.gz, nixos-22.05, nixos-21.11-21.11"`                                                           │
│ - channels(kai): `"home-manager-20.09, nixos-20.09.2497.4a75ca4a4e7"`                                                                                                      │
│ - nixpkgs: `/nix/store/jkl0nk32sz83k6dm15lm8hqv2ack463w-source` 
```
Yes, I know it's broken, but the system is configured via nix flakes only and I don't have problems with containers usually.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210746

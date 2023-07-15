From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dendrite 0.13.1 - level=panic msg="failed to connect to room server db" error="unable to insert executed migrations: unable to prepare insert statement: database is locked"
Date: Sat, 15 Jul 2023 09:49:24 +0000
Message-ID: <243621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243621
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Matrix server dendrite does not start after upgrade to 0.13.1
This is fixed in https://github.com/matrix-org/dendrite/pull/3144 - Prepare statement on an existing transaction

### Steps To Reproduce
Steps to reproduce the behavior:
1. have dendrite < 0.13.1 running as a service with sqlite as database backend
2. run `nixos-rebuild switch --upgrade` which upgrades dendrite to 0.13.1 as per https://github.com/NixOS/nixpkgs/pull/242183

### Expected behavior
Matrix server dendrite not crashing

### Screenshots
```console
systemd[1]: Starting Dendrite Matrix homeserver...
systemd[1]: Started Dendrite Matrix homeserver.
dendrite[3295831]: time="2023-07-14T22:03:41.127612580Z" level=info msg="Dendrite version 0.13.1"
dendrite[3295831]: time="2023-07-14T22:03:46.389018889Z" level=panic msg="failed to connect to room server db" error="unable to insert executed migrations: unable to prepare insert statement: database is locked"
dendrite[3295831]: panic: (*logrus.Entry) 0xc000394380
dendrite[3295831]: goroutine 1 [running]:
dendrite[3295831]: github.com/sirupsen/logrus.(*Entry).log(0xc000394310, 0x0, {0xc00048c090, 0x23})
dendrite[3295831]:         github.com/sirupsen/logrus@v1.9.3/entry.go:260 +0x4d6
dendrite[3295831]: github.com/sirupsen/logrus.(*Entry).Log(0xc000394310, 0x0, {0xc00016d318?, 0xf43425?, 0x0?})
dendrite[3295831]:         github.com/sirupsen/logrus@v1.9.3/entry.go:304 +0x4f
dendrite[3295831]: github.com/sirupsen/logrus.(*Entry).Panic(...)
dendrite[3295831]:         github.com/sirupsen/logrus@v1.9.3/entry.go:342
dendrite[3295831]: github.com/MFAshby/stdemuxerhook.(*StdDemuxerHook).Fire(0x0?, 0xc000394230)
dendrite[3295831]:         github.com/MFAshby/stdemuxerhook@v1.0.0/stdemuxerhook.go:58 +0x19e
dendrite[3295831]: github.com/sirupsen/logrus.LevelHooks.Fire(0xc00016d458?, 0x16d428?, 0x4?)
dendrite[3295831]:         github.com/sirupsen/logrus@v1.9.3/hooks.go:28 +0x7a
dendrite[3295831]: github.com/sirupsen/logrus.(*Entry).fireHooks(0xc000394230)
dendrite[3295831]:         github.com/sirupsen/logrus@v1.9.3/entry.go:280 +0x1f0
dendrite[3295831]: github.com/sirupsen/logrus.(*Entry).log(0xc000394070, 0x0, {0xc00048c060, 0x23})
dendrite[3295831]:         github.com/sirupsen/logrus@v1.9.3/entry.go:242 +0x3c5
dendrite[3295831]: github.com/sirupsen/logrus.(*Entry).Log(0xc000394070, 0x0, {0xc00016d718?, 0x0?, 0x0?})
dendrite[3295831]:         github.com/sirupsen/logrus@v1.9.3/entry.go:304 +0x4f
dendrite[3295831]: github.com/sirupsen/logrus.(*Entry).Logf(0xc000394070, 0x0, {0x183fd05?, 0x1616760?}, {0x0?, 0x5a?, 0x2?})
dendrite[3295831]:         github.com/sirupsen/logrus@v1.9.3/entry.go:349 +0x85
dendrite[3295831]: github.com/sirupsen/logrus.(*Entry).Panicf(...)
dendrite[3295831]:         github.com/sirupsen/logrus@v1.9.3/entry.go:387
dendrite[3295831]: github.com/matrix-org/dendrite/roomserver.NewInternalAPI(0xc000134320, 0xc000510000, {0x0, {0x0, 0x0}, {{0x0, 0x0}, 0x5a, 0x2, 0xffffffffffffffff}, ...}, ...)
dendrite[3295831]:         github.com/matrix-org/dendrite/roomserver/roomserver.go:41 +0x145
dendrite[3295831]: main.main()
dendrite[3295831]:         github.com/matrix-org/dendrite/cmd/dendrite/main.go:152 +0xc25
systemd[1]: dendrite.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
systemd[1]: dendrite.service: Failed with result 'exit-code'.
```
### Additional context
fixed in https://github.com/matrix-org/dendrite/pull/3144

### Notify maintainers
@sefidel

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.1, NixOS, 23.11 (Tapir), 23.11pre504215.af59b3fb98b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - channels(ookhoi): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243621

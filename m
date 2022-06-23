From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: matrix-appservice-irc: wait for database
Date: Thu, 23 Jun 2022 09:05:38 +0000
Message-ID: <178692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178692
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The appservices does not wait for the postgresql database and subsequently fails to start.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure appservice irc with postgresql database backend
2. Reboot the machine
3. Watch the service start being racy

### Expected behavior
Wait for PostgreSQL to start up

### Additional context
```
systemd[1]: Starting Matrix-IRC bridge...
matrix-appservice-irc-pre-start[631]: 2022-06-23 10:54:57 INFO:IrcServer Reconfiguring irc.hackint.org
matrix-appservice-irc-pre-start[631]: 2022-06-23 10:54:57 WARN:IrcServer You have configured your aliasTemplate to not include a prefix hash. This means that only channels starting with a hash are supported by the bridge.
systemd[1]: Started Matrix-IRC bridge.
matrix-appservice-irc[748]: 2022-06-23 10:54:59 INFO:IrcBridge Using PgDataStore for Datastore
matrix-appservice-irc[748]: 2022-06-23 10:54:59 INFO:CryptoStore Private key loaded from /var/lib/matrix-appservice-irc/passkey.pem - IRC password encryption enabled.
matrix-appservice-irc[748]: 2022-06-23 10:54:59 INFO:PgDatastore Starting postgres database engine
matrix-appservice-irc[748]: 2022-06-23 10:54:59 ERROR:PgDatastore Failed to get schema version: error: the database system is starting up
matrix-appservice-irc[748]:     at Parser.parseErrorMessage (/nix/store/38vwmmilc7316q1djmk1xas6ygnn553d-matrix-appservice-irc-0.34.0/lib/node_modules/matrix-appservice-irc/node_modules/pg-protocol/dist/parser.js:287:98)
matrix-appservice-irc[748]:     at Parser.handlePacket (/nix/store/38vwmmilc7316q1djmk1xas6ygnn553d-matrix-appservice-irc-0.34.0/lib/node_modules/matrix-appservice-irc/node_modules/pg-protocol/dist/parser.js:126:29)
matrix-appservice-irc[748]:     at Parser.parse (/nix/store/38vwmmilc7316q1djmk1xas6ygnn553d-matrix-appservice-irc-0.34.0/lib/node_modules/matrix-appservice-irc/node_modules/pg-protocol/dist/parser.js:39:38)
matrix-appservice-irc[748]:     at Socket.<anonymous> (/nix/store/38vwmmilc7316q1djmk1xas6ygnn553d-matrix-appservice-irc-0.34.0/lib/node_modules/matrix-appservice-irc/node_modules/pg-protocol/dist/index.js:11:42)
matrix-appservice-irc[748]:     at Socket.emit (node:events:527:28)
matrix-appservice-irc[748]:     at Socket.emit (node:domain:475:12)
matrix-appservice-irc[748]:     at addChunk (node:internal/streams/readable:315:12)
matrix-appservice-irc[748]:     at readableAddChunk (node:internal/streams/readable:289:9)
matrix-appservice-irc[748]:     at Socket.Readable.push (node:internal/streams/readable:228:10)
matrix-appservice-irc[748]:     at Pipe.onStreamRead (node:internal/stream_base_commons:190:23) {
matrix-appservice-irc[748]:   length: 104,
matrix-appservice-irc[748]:   severity: 'FATAL',
matrix-appservice-irc[748]:   code: '57P03',
matrix-appservice-irc[748]:   detail: undefined,
matrix-appservice-irc[748]:   hint: undefined,
matrix-appservice-irc[748]:   position: undefined,
matrix-appservice-irc[748]:   internalPosition: undefined,
matrix-appservice-irc[748]:   internalQuery: undefined,
matrix-appservice-irc[748]:   where: undefined,
matrix-appservice-irc[748]:   schema: undefined,
matrix-appservice-irc[748]:   table: undefined,
matrix-appservice-irc[748]:   column: undefined,
matrix-appservice-irc[748]:   dataType: undefined,
matrix-appservice-irc[748]:   constraint: undefined,
matrix-appservice-irc[748]:   file: 'postmaster.c',
matrix-appservice-irc[748]:   line: '2325',
matrix-appservice-irc[748]:   routine: 'ProcessStartupPacket'
matrix-appservice-irc[748]: }
matrix-appservice-irc[748]: 2022-06-23 10:54:59 ERROR:CLI Failed to run bridge.
matrix-appservice-irc[748]: 2022-06-23 10:54:59 ERROR:CLI Error: {}
matrix-appservice-irc[748]: 2022-06-23 10:54:59 ERROR:CLI Error: Couldn't fetch schema version
matrix-appservice-irc[748]:     at PgDataStore.getSchemaVersion (/nix/store/38vwmmilc7316q1djmk1xas6ygnn553d-matrix-appservice-irc-0.34.0/lib/node_modules/matrix-appservice-irc/lib/datastore/postgres/PgDataStore.js:585:15)
matrix-appservice-irc[748]:     at processTicksAndRejections (node:internal/process/task_queues:96:5)
matrix-appservice-irc[748]:     at async PgDataStore.ensureSchema (/nix/store/38vwmmilc7316q1djmk1xas6ygnn553d-matrix-appservice-irc-0.34.0/lib/node_modules/matrix-appservice-irc/lib/datastore/postgres/PgDataStore.js:537:30)
matrix-appservice-irc[748]:     at async IrcBridge.run (/nix/store/38vwmmilc7316q1djmk1xas6ygnn553d-matrix-appservice-irc-0.34.0/lib/node_modules/matrix-appservice-irc/lib/bridge/IrcBridge.js:478:13)
matrix-appservice-irc[748]:     at async Object.runBridge (/nix/store/38vwmmilc7316q1djmk1xas6ygnn553d-matrix-appservice-irc-0.34.0/lib/node_modules/matrix-appservice-irc/lib/main.js:131:5)
systemd[1]: matrix-appservice-irc.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: matrix-appservice-irc.service: Failed with result 'exit-code'.
systemd[1]: matrix-appservice-irc.service: Consumed 5.015s CPU time, no IP traffic.
```
### Notify maintainers

@piegamesde

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.11 (Raccoon), 22.11pre381981.cac45c69ab4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178692

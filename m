From: "Dehumanizer77" <Dehumanizer77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unifi does not start in NixOS 23.05
Date: Tue, 06 Jun 2023 15:07:36 +0000
Message-ID: <236293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236293
X-GitHub-Login: Dehumanizer77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Unifi controller does not start after NixOS upgrade.

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable unifi service with services.unifi.unifiPackage = pkgs.unifi; (i.e. unifi 7.3.83 as of now)
2. the service does not start (due to mongodb restarting in a loop, see bellow)

### Additional context
mongodb is restarting in a loop, producing these logs:
```console
2023-06-06T13:56:58.005+0000 I  CONTROL  [main] ***** SERVER RESTARTED *****
2023-06-06T13:56:58.011+0000 I  CONTROL  [main] Automatically disabling TLS 1.0, to force-enable TLS 1.0 specify --sslDisabledProtocols 'none'
2023-06-06T13:56:58.012+0000 W  ASIO     [main] No TransportLayer configured during NetworkInterface startup
2023-06-06T13:56:58.013+0000 I  CONTROL  [initandlisten] MongoDB starting : pid=7712 port=27117 dbpath=/var/lib/unifi/data/db 64-bit host=unifi1
2023-06-06T13:56:58.013+0000 I  CONTROL  [initandlisten] db version v4.2.24
2023-06-06T13:56:58.013+0000 I  CONTROL  [initandlisten] git version: 5e4ec1d24431fcdd28b579a024c5c801b8cde4e2
2023-06-06T13:56:58.013+0000 I  CONTROL  [initandlisten] OpenSSL version: OpenSSL 3.0.8 7 Feb 2023
2023-06-06T13:56:58.013+0000 I  CONTROL  [initandlisten] allocator: tcmalloc
2023-06-06T13:56:58.013+0000 I  CONTROL  [initandlisten] modules: none
2023-06-06T13:56:58.013+0000 I  CONTROL  [initandlisten] build environment:
2023-06-06T13:56:58.014+0000 I  CONTROL  [initandlisten]     distarch: x86_64
2023-06-06T13:56:58.014+0000 I  CONTROL  [initandlisten]     target_arch: x86_64
2023-06-06T13:56:58.014+0000 I  CONTROL  [initandlisten] options: { net: { bindIp: "127.0.0.1", port: 27117, unixDomainSocket: { pathPrefix: "/var/lib/unifi/run" } }, processManagement: { pidFilePath: "/var/lib/unifi/run/mongod.pid" }, storage: { dbPath: "/var/lib/unifi/data/db", wiredTiger: { engineConfig: { configString: "cache_size=256M" } } }, systemLog: { destination: "file", logAppend: true, logRotate: "reopen", path: "/var/lib/unifi/logs/mongod.log" } }
2023-06-06T13:56:58.014+0000 I  STORAGE  [initandlisten] Detected data files in /var/lib/unifi/data/db created by the 'wiredTiger' storage engine, so setting the active storage engine to 'wiredTiger'.
2023-06-06T13:56:58.015+0000 I  STORAGE  [initandlisten] 
2023-06-06T13:56:58.015+0000 I  STORAGE  [initandlisten] ** WARNING: Using the XFS filesystem is strongly recommended with the WiredTiger storage engine
2023-06-06T13:56:58.015+0000 I  STORAGE  [initandlisten] **          See http://dochub.mongodb.org/core/prodnotes-filesystem
2023-06-06T13:56:58.015+0000 I  STORAGE  [initandlisten] wiredtiger_open config: create,cache_size=445M,cache_overflow=(file_max=0M),session_max=33000,eviction=(threads_min=4,threads_max=4),config_base=false,statistics=(fast),log=(enabled=true,archive=true,path=journal,compressor=snappy),file_manager=(close_idle_time=100000,close_scan_interval=10,close_handle_minimum=250),statistics_log=(wait=0),verbose=[recovery_progress,checkpoint_progress],cache_size=256M
2023-06-06T13:56:58.661+0000 I  STORAGE  [initandlisten] WiredTiger message [1686059818:661279][7712:0x7f83dd33eb00], txn-recover: Recovering log 1671 through 1672
2023-06-06T13:56:58.746+0000 I  STORAGE  [initandlisten] WiredTiger message [1686059818:746092][7712:0x7f83dd33eb00], txn-recover: Recovering log 1672 through 1672
2023-06-06T13:56:58.830+0000 I  STORAGE  [initandlisten] WiredTiger message [1686059818:830461][7712:0x7f83dd33eb00], txn-recover: Main recovery loop: starting at 1671/768 to 1672/256
2023-06-06T13:56:58.925+0000 I  STORAGE  [initandlisten] WiredTiger message [1686059818:925578][7712:0x7f83dd33eb00], txn-recover: Recovering log 1671 through 1672
2023-06-06T13:56:58.990+0000 I  STORAGE  [initandlisten] WiredTiger message [1686059818:990704][7712:0x7f83dd33eb00], txn-recover: Recovering log 1672 through 1672
2023-06-06T13:56:59.036+0000 I  STORAGE  [initandlisten] WiredTiger message [1686059819:36803][7712:0x7f83dd33eb00], txn-recover: Set global recovery timestamp: (0, 0)
2023-06-06T13:56:59.072+0000 I  RECOVERY [initandlisten] WiredTiger recoveryTimestamp. Ts: Timestamp(0, 0)
2023-06-06T13:56:59.075+0000 I  STORAGE  [initandlisten] WiredTigerKVEngine shutting down
2023-06-06T13:56:59.075+0000 I  STORAGE  [initandlisten] Shutting down session sweeper thread
2023-06-06T13:56:59.075+0000 I  STORAGE  [initandlisten] Finished shutting down session sweeper thread
2023-06-06T13:56:59.075+0000 I  STORAGE  [initandlisten] Shutting down journal flusher thread
2023-06-06T13:56:59.175+0000 I  STORAGE  [initandlisten] Finished shutting down journal flusher thread
2023-06-06T13:56:59.175+0000 I  STORAGE  [initandlisten] Shutting down checkpoint thread
2023-06-06T13:56:59.175+0000 I  STORAGE  [initandlisten] Finished shutting down checkpoint thread
2023-06-06T13:56:59.175+0000 I  STORAGE  [initandlisten] Downgrading WiredTiger datafiles.
2023-06-06T13:56:59.208+0000 I  STORAGE  [initandlisten] WiredTiger message [1686059819:208616][7712:0x7f83dd33eb00], txn-recover: Recovering log 1672 through 1673
2023-06-06T13:56:59.257+0000 I  STORAGE  [initandlisten] WiredTiger message [1686059819:257215][7712:0x7f83dd33eb00], txn-recover: Recovering log 1673 through 1673
2023-06-06T13:56:59.342+0000 I  STORAGE  [initandlisten] WiredTiger message [1686059819:342575][7712:0x7f83dd33eb00], txn-recover: Main recovery loop: starting at 1672/2176 to 1673/256
2023-06-06T13:56:59.437+0000 I  STORAGE  [initandlisten] WiredTiger message [1686059819:437246][7712:0x7f83dd33eb00], txn-recover: Recovering log 1672 through 1673
2023-06-06T13:56:59.501+0000 I  STORAGE  [initandlisten] WiredTiger message [1686059819:501616][7712:0x7f83dd33eb00], txn-recover: Recovering log 1673 through 1673
2023-06-06T13:56:59.549+0000 I  STORAGE  [initandlisten] WiredTiger message [1686059819:549393][7712:0x7f83dd33eb00], txn-recover: Set global recovery timestamp: (0, 0)
2023-06-06T13:56:59.634+0000 I  STORAGE  [initandlisten] exception in initAndListen: MustDowngrade: Collection does not have UUID in KVCatalog. Collection: ace.account, terminating
2023-06-06T13:56:59.634+0000 I  REPL     [initandlisten] Stepping down the ReplicationCoordinator for shutdown, waitTime: 10000ms
2023-06-06T13:56:59.634+0000 I  SHARDING [initandlisten] Shutting down the WaitForMajorityService
2023-06-06T13:56:59.634+0000 I  NETWORK  [initandlisten] shutdown: going to close listening sockets...
2023-06-06T13:56:59.634+0000 I  NETWORK  [initandlisten] Shutting down the global connection pool
2023-06-06T13:56:59.634+0000 I  STORAGE  [initandlisten] Shutting down the FlowControlTicketholder
2023-06-06T13:56:59.634+0000 I  -        [initandlisten] Stopping further Flow Control ticket acquisitions.
2023-06-06T13:56:59.635+0000 I  INDEX    [initandlisten] Shutting down the IndexBuildsCoordinator
2023-06-06T13:56:59.635+0000 I  NETWORK  [initandlisten] Shutting down the ReplicaSetMonitor
2023-06-06T13:56:59.635+0000 I  CONTROL  [initandlisten] Shutting down free monitoring
2023-06-06T13:56:59.635+0000 I  FTDC     [initandlisten] Shutting down full-time data capture
2023-06-06T13:56:59.635+0000 I  STORAGE  [initandlisten] Shutting down the HealthLog
2023-06-06T13:56:59.635+0000 I  -        [initandlisten] Dropping the scope cache for shutdown
2023-06-06T13:56:59.635+0000 I  CONTROL  [initandlisten] now exiting
2023-06-06T13:56:59.635+0000 I  CONTROL  [initandlisten] shutting down with code:100

```
services.unifi.mongodbPackage is not set, so the mongodb is default at 4.2. With our previous generation, mongodb was 3.4

### Notify maintainers

@globin 
@Patryk27 
@pennae 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236293

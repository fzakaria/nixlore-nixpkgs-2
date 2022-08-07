From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/patroni: init
Date: Sun, 07 Aug 2022 14:05:13 +0000
Message-ID: <185039.r1064425373@nixpkgs.nixlore.dev>
In-Reply-To: <185039@nixpkgs.nixlore.dev>
References: <185039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185039#pullrequestreview-1064425373
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

more module maintainers is very appreciated :D

looks like the patroni test is failing with odd python errors:
```
node2 # [   62.310696] patroni-start[1060]: Traceback (most recent call last):
node2 # [   62.312397] patroni-start[1060]:   File "/nix/store/09x7b9dnxix6254ry2wlmf9dsiqq9za9-patroni-2.1.3/bin/.patroni-wrapped", line 9, in <module>
node2 # [   62.317008] patroni-start[1060]:     sys.exit(main())
node2 # [   62.319381] patroni-start[1060]:   File "/nix/store/09x7b9dnxix6254ry2wlmf9dsiqq9za9-patroni-2.1.3/lib/python3.9/site-packages/patroni/__main__.py", line 143, in main
node2 # [   62.324128] patroni-start[1060]:     return patroni_main()
node2 # [   62.326276] patroni-start[1060]:   File "/nix/store/09x7b9dnxix6254ry2wlmf9dsiqq9za9-patroni-2.1.3/lib/python3.9/site-packages/patroni/__main__.py", line 135, in patroni_main
node2 # [   62.330734] patroni-start[1060]:     abstract_main(Patroni, schema)
node2 # [   62.333194] patroni-start[1060]:   File "/nix/store/09x7b9dnxix6254ry2wlmf9dsiqq9za9-patroni-2.1.3/lib/python3.9/site-packages/patroni/daemon.py", line 98, in abstract_main
node2 # [   62.337358] patroni-start[1060]:     controller = cls(config)
node2 # [   62.339383] patroni-start[1060]:   File "/nix/store/09x7b9dnxix6254ry2wlmf9dsiqq9za9-patroni-2.1.3/lib/python3.9/site-packages/patroni/__main__.py", line 25, in __init__
node2 # [   62.343567] patroni-start[1060]:     self.dcs = get_dcs(self.config)
node2 # [   62.349066] patroni-start[1060]:   File "/nix/store/09x7b9dnxix6254ry2wlmf9dsiqq9za9-patroni-2.1.3/lib/python3.9/site-packages/patroni/dcs/__init__.py", line 97, in get_dcs
node2 # [   62.355152] patroni-start[1060]:     return item(config[name])
node2 # [   62.357122] patroni-start[1060]:   File "/nix/store/09x7b9dnxix6254ry2wlmf9dsiqq9za9-patroni-2.1.3/lib/python3.9/site-packages/patroni/dcs/raft.py", line 269, in __init__
node2 # [   62.364210] patroni-start[1060]:     self._sync_obj = KVStoreTTL(ready_event.set, self._on_set, self._on_delete, commandsWaitLeader=False, **config)
node3 # [   62.350843] patroni-start[798]: 2022-08-07 14:02:13,549 INFO: no action. I am (node3), the leader with the lock
node2 # [   62.371232] patroni-start[1060]:   File "/nix/store/09x7b9dnxix6254ry2wlmf9dsiqq9za9-patroni-2.1.3/lib/python3.9/site-packages/patroni/dcs/raft.py", line 124, in __init__
node2 # [   62.375213] patroni-start[1060]:     super(KVStoreTTL, self).__init__(self_addr, partner_addrs, conf)
node2 # [   62.379162] patroni-start[1060]:   File "/nix/store/09x7b9dnxix6254ry2wlmf9dsiqq9za9-patroni-2.1.3/lib/python3.9/site-packages/patroni/dcs/raft.py", line 71, in __init__
node2 # [   62.386234] patroni-start[1060]:     super(DynMemberSyncObj, self).__init__(selfAddress, partnerAddrs, conf, transportClass=_TCPTransport)
node2 # [   62.393179] patroni-start[1060]:   File "/nix/store/pcpg66fjsn7vah409hynkhirsjphxdya-python3.9-pysyncobj-0.3.11/lib/python3.9/site-packages/pysyncobj/syncobj.py", line 161, in __init__
node2 # [   62.396355] patroni-start[1060]:     self.__raftLog = createJournal(self.__conf.journalFile)
node2 # [   62.402199] patroni-start[1060]:   File "/nix/store/pcpg66fjsn7vah409hynkhirsjphxdya-python3.9-pysyncobj-0.3.11/lib/python3.9/site-packages/pysyncobj/journal.py", line 258, in createJournal
node2 # [   62.406127] patroni-start[1060]:     return FileJournal(journalFile)
node2 # [   62.408142] patroni-start[1060]:   File "/nix/store/pcpg66fjsn7vah409hynkhirsjphxdya-python3.9-pysyncobj-0.3.11/lib/python3.9/site-packages/pysyncobj/journal.py", line 179, in __init__
node2 # [   62.415208] patroni-start[1060]:     idx, term = struct.unpack('<QQ', nextRecordData[:16])
node2 # [   62.421179] patroni-start[1060]: struct.error: unpack requires a buffer of 16 bytes
```

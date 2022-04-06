From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] goreman: enable tests
Date: Wed, 06 Apr 2022 14:08:52 +0000
Message-ID: <167538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167538
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

goreman: enable tests

```
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
=== RUN   TestGoreman
[36m14:04:04 web2 | [mStarting web2 on port 100
[33m14:04:04 web4 | [mStarting web4 on port 300
[35m14:04:04 web3 | [mStarting web3 on port 200
[32m14:04:04 web1 | [mStarting web1 on port 0
[33m14:04:04 web4 | [mTerminating web4
[32m14:04:04 web1 | [mTerminating web1
[36m14:04:04 web2 | [mTerminating web2
[35m14:04:04 web3 | [mTerminating web3
--- PASS: TestGoreman (0.10s)
=== RUN   TestGoremanSignal
[36m14:04:04 web2 | [mStarting web2 on port 100
[33m14:04:04 web4 | [mStarting web4 on port 300
[32m14:04:04 web1 | [mStarting web1 on port 0
[35m14:04:04 web3 | [mStarting web3 on port 200
[32m14:04:04 web1 | [mTerminating web1
[36m14:04:04 web2 | [mTerminating web2
[35m14:04:04 web3 | [mTerminating web3
[33m14:04:04 web4 | [mTerminating web4
--- PASS: TestGoremanSignal (0.10s)
=== RUN   TestGoremanExitsOnError
[35m14:04:04 web3 | [mStarting web3 on port 200
[33m14:04:04 web4 | [mStarting web4 on port 300
[32m14:04:04 web1 | [mStarting web1 on port 0
[36m14:04:04 web2 | [mStarting web2 on port 100
[36m14:04:04 web2 | [m/bin/sh: foobarbangbazunknownproc: not found
[36m14:04:04 web2 | [mTerminating web2
[32m14:04:04 web1 | [mTerminating web1
[35m14:04:04 web3 | [mTerminating web3
[33m14:04:04 web4 | [mTerminating web4
--- PASS: TestGoremanExitsOnError (0.01s)
=== RUN   TestGoremanExitsOnErrorOtherWay
[36m14:04:04 web2 | [mStarting web2 on port 100
[32m14:04:04 web1 | [mStarting web1 on port 0
[33m14:04:04 web4 | [mStarting web4 on port 300
[35m14:04:04 web3 | [mStarting web3 on port 200
[36m14:04:04 web2 | [mTerminating web2
[32m14:04:04 web1 | [mTerminating web1
[35m14:04:04 web3 | [mTerminating web3
[33m14:04:04 web4 | [mTerminating web4
--- PASS: TestGoremanExitsOnErrorOtherWay (0.01s)
=== RUN   TestGoremanStopProcDoesntStopOtherProcs
[33m14:04:04 web4 | [mStarting web4 on port 300
[36m14:04:04 web2 | [mStarting web2 on port 100
[35m14:04:04 web3 | [mStarting web3 on port 200
[32m14:04:04 web1 | [mStarting web1 on port 0
[36m14:04:05 web2 | [mTerminating web2
--- PASS: TestGoremanStopProcDoesntStopOtherProcs (1.04s)
PASS
ok  	github.com/mattn/goreman	1.263s
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/167538
base-commit: d8068bc6a8dbe8c41d89c1e31855286cd22ced06

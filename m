From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.cirq-core: 0.11.0 -> 0.12.0
Date: Sun, 19 Sep 2021 18:25:15 +0000
Message-ID: <138502.c922516041@nixpkgs.nixlore.dev>
In-Reply-To: <138502@nixpkgs.nixlore.dev>
References: <138502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138502#issuecomment-922516041
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python39Packages.rpcq` on macos 10.15:

```
=========================== short test summary info ============================
FAILED rpcq/test/test_auth.py::test_client_backlog - TimeoutError: Timeout on...
FAILED rpcq/test/test_rpc.py::test_client_backlog - TimeoutError: Timeout on ...
=================== 2 failed, 32 passed in 117.45s (0:01:57) ===================
```

This appears to be a time-sensitive test anyway, which are often good to disable due to their flakiness.

Edit: actually I get the same and more on nixos x86_64:

```
=========================== short test summary info ============================
FAILED rpcq/test/test_rpc.py::test_client_backlog - TimeoutError: Timeout on ...
FAILED rpcq/test/test_rpc.py::test_client_backlog - TimeoutError: Timeout on ...
ERROR rpcq/test/test_rpc.py::test_client_backlog - ProcessLookupError: [Errno...
ERROR rpcq/test/test_rpc.py::test_client_backlog - ProcessLookupError: [Errno...
==================== 1 failed, 33 passed, 1 error in 11.59s ====================
```

This is on quite a heavily loaded build system.

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-velbus: 2.1.2 -> 2.1.4
Date: Mon, 07 Jun 2021 00:19:34 +0000
Message-ID: <125935.c855490135@nixpkgs.nixlore.dev>
In-Reply-To: <125935@nixpkgs.nixlore.dev>
References: <125935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125935#issuecomment-855490135
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we should probably cap the number of threads `pytest-xdist` can spawn for home-assistant. Having 128 in parallel  creates some weird errors:

```
[ 66%]
......................................................
Fatal Python error: Segmentation fault

Thread 0x00007ffdca7d9640 (most recent call first):
  File "/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/concurrent/futures/thread.py", line 78 in _worker
  File "/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/threading.py", line 870 in run
  File "/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/threading.py", line 932 in _bootstrap_inner
  File "/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/threading.py", line 890 in _bootstrap

Thread 0x00007ffff708e640 (most recent call first):
  File "/nix/store/yd32vq9p016bwbyrs4jhlcjjr8dn988c-python3.8-execnet-1.8.0/lib/python3.8/site-packages/execnet/gateway_base.py", line 400 in read
  File "/nix/store/yd32vq9p016bwbyrs4jhlcjjr8dn988c-python3.8-execnet-1.8.0/lib/python3.8/site-packages/execnet/gateway_base.py", line 432 in from_io
  File "/nix/store/yd32vq9p016bwbyrs4jhlcjjr8dn988c-python3.8-execnet-1.8.0/lib/python3.8/site-packages/execnet/gateway_base.py", line 967 in _thread_receiver
  File "/nix/store/yd32vq9p016bwbyrs4jhlcjjr8dn988c-python3.8-execnet-1.8.0/lib/python3.8/site-packages/execnet/gateway_base.py", line 220 in run
  File "/nix/store/yd32vq9p016bwbyrs4jhlcjjr8dn988c-python3.8-execnet-1.8.0/lib/python3.8/site-packages/execnet/gateway_base.py", line 285 in _perform_spawn

Current thread 0x00007ffff784af80 (most recent call first):
  File "/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/unittest/mock.py", line 2076 in __init__
  File "/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/unittest/mock.py", line 2030 in _mock_set_magics
  File "/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/unittest/mock.py", line 2005 in __init__
  File "/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/unittest/mock.py", line 2607 in create_autospec
  File "/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/unittest/mock.py", line 2623 in create_autospec
  File "/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/unittest/mock.py", line 1477 in __enter__
  File "/build/source/tests/components/plex/conftest.py", line 337 in mock_websocket
  ```

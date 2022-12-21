From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.26.2 -> 0.26.5
Date: Wed, 21 Dec 2022 13:34:13 +0000
Message-ID: <194543.c1361319127@nixpkgs.nixlore.dev>
In-Reply-To: <194543@nixpkgs.nixlore.dev>
References: <194543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194543#issuecomment-1361319127
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should merge in favor of other platforms and a separate PR can land to fix specific OS/arch pairs that fail. I'm seeing build failures (test) even in `0.26.2` so I'd like to take advantage of this fixed derivation:
```
ERROR: test_prewarming (kitty_tests.prewarm.Prewarm)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/kitty/launcher/../../kitty_tests/prewarm.py", line 59, in test_prewarming
    data = json.loads(pty.screen_contents())
    child = Child(child_id=0, child_process_pid=3158)
    cols = 317
    cwd = '/build'
    env = {'TEST_ENV_PASS': 'xyz'}
    fork_prewarm_process = <function fork_prewarm_process at 0x7ffff577c940>
    opts = <kitty.options.types.Options object at 0x7ffff56f4f10>
    p = <kitty.prewarm.PrewarmProcess object at 0x7ffff56f5bd0>
    pty = <kitty_tests.PTY object at 0x7ffff56f5180>
    self = <kitty_tests.prewarm.Prewarm testMethod=test_prewarming>
    stdin_data = 'from_stdin'
    ttyname = '/dev/pts/0'
  File "/nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9/lib/python3.10/json/__init__.py", line 346, in loads
    return _default_decoder.decode(s)
    cls = None
    kw = {}
    object_hook = None
    object_pairs_hook = None
    parse_constant = None
    parse_float = None
    parse_int = None
    s = '{\n  "cterm": "/dev/tty",\n  "ttyname": "/dev/pts/0",\n  "cols": 317,\n  "cwd": "/build",\n  "env": {\n    "TEST_ENV_PASS": "xyz"\n  },\n  "pid": 3158,\n  "font_family": "prewarm",\n  "stdin": "from_stdin",\n  "done": "hello"'
  File "/nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9/lib/python3.10/json/decoder.py", line 337, in decode
    obj, end = self.raw_decode(s, idx=_w(s, 0).end())
    _w = <built-in method match of re.Pattern object at 0x7ffff73ad8a0>
    s = '{\n  "cterm": "/dev/tty",\n  "ttyname": "/dev/pts/0",\n  "cols": 317,\n  "cwd": "/build",\n  "env": {\n    "TEST_ENV_PASS": "xyz"\n  },\n  "pid": 3158,\n  "font_family": "prewarm",\n  "stdin": "from_stdin",\n  "done": "hello"'
    self = <json.decoder.JSONDecoder object at 0x7ffff7256320>
  File "/nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9/lib/python3.10/json/decoder.py", line 353, in raw_decode
    obj, end = self.scan_once(s, idx)
    idx = 0
    s = '{\n  "cterm": "/dev/tty",\n  "ttyname": "/dev/pts/0",\n  "cols": 317,\n  "cwd": "/build",\n  "env": {\n    "TEST_ENV_PASS": "xyz"\n  },\n  "pid": 3158,\n  "font_family": "prewarm",\n  "stdin": "from_stdin",\n  "done": "hello"'
    self = <json.decoder.JSONDecoder object at 0x7ffff7256320>
json.decoder.JSONDecodeError: Expecting ',' delimiter: line 12 column 18 (char 214)

----------------------------------------------------------------------
Ran 139 tests in 51.091s

FAILED (errors=1, skipped=3)
make: *** [Makefile:16: test] Error 1
```

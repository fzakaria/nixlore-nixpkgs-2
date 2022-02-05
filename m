From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pamela: enable tests
Date: Sat, 05 Feb 2022 19:46:57 +0000
Message-ID: <158056.c1030687967@nixpkgs.nixlore.dev>
In-Reply-To: <158056@nixpkgs.nixlore.dev>
References: <158056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158056#issuecomment-1030687967
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:
```
builder for '/nix/store/hp4jjy4fysjmkb8d51ja9v3sxaf9d238-python3.9-pamela-1.0.0.drv' failed with exit code 1; last 10 log lines:
    File "<frozen importlib._bootstrap>", line 1007, in _find_and_load
    File "<frozen importlib._bootstrap>", line 986, in _find_and_load_unlocked
    File "<frozen importlib._bootstrap>", line 680, in _load_unlocked
    File "<frozen importlib._bootstrap_external>", line 850, in exec_module
    File "<frozen importlib._bootstrap>", line 228, in _call_with_frames_removed
    File "/nix/store/p53jsiq9w9l4vq0kbd1knvqhq6qcgwrn-python3.9-pamela-1.0.0/lib/python3.9/site-packages/pamela.py", line 49, in <module>
      LIBPAM = CDLL("/nix/store/m195xzyn1gwv0jjksynvwbn4j7822n9n-openpam-20170430/lib/libpam.so")
    File "/nix/store/df2vs5yxfwj2flslf6ng0a0w8swdwgp7-python3-3.9.9/lib/python3.9/ctypes/__init__.py", line 374, in __init__
      self._handle = _dlopen(self._name, mode)
  OSError: dlopen(/nix/store/m195xzyn1gwv0jjksynvwbn4j7822n9n-openpam-20170430/lib/libpam.so, 6): image not found
```
FWIW `/nix/store/m195xzyn1gwv0jjksynvwbn4j7822n9n-openpam-20170430/lib/libpam.dylib` _does_ exist.

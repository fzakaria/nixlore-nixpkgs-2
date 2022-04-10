From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.servefile: init at 0.5.3
Date: Sun, 10 Apr 2022 01:57:06 +0000
Message-ID: <147307.c1094157552@nixpkgs.nixlore.dev>
In-Reply-To: <147307@nixpkgs.nixlore.dev>
References: <147307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147307#issuecomment-1094157552
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant failure appears to be
```
Traceback (most recent call last):
  File "/nix/store/9px00aaqzb6n5p03i9wd8rx3msg95y9r-python3-3.9.11/lib/python3.9/runpy.py", line 197, in _run_module_as_main
    return _run_code(code, main_globals, None,
  File "/nix/store/9px00aaqzb6n5p03i9wd8rx3msg95y9r-python3-3.9.11/lib/python3.9/runpy.py", line 87, in _run_code
    exec(code, run_globals)
  File "/build/source/servefile/__main__.py", line 3, in <module>
    servefile.main()
  File "/build/source/servefile/servefile.py", line 1248, in main
    server.serve()
  File "/build/source/servefile/servefile.py", line 974, in serve
    self.server.append(self._createServer(self.handler))
  File "/build/source/servefile/servefile.py", line 949, in _createServer
    self.genKeyPair()
  File "/build/source/servefile/servefile.py", line 894, in genKeyPair
    for ip in self.getIPs() + ["127.0.0.1", "::1"]:
TypeError: unsupported operand type(s) for +: 'NoneType' and 'list'
```

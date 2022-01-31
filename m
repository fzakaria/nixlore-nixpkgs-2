From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python311: 3.11a2 -> 3.11a4
Date: Mon, 31 Jan 2022 04:52:01 +0000
Message-ID: <151713.c1025379245@nixpkgs.nixlore.dev>
In-Reply-To: <151713@nixpkgs.nixlore.dev>
References: <151713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151713#issuecomment-1025379245
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can't build requests because docutils is failing, but `python311` builds fine
```
error: builder for '/nix/store/2yxv5mar2ccssh631vqxml7jva74mnjs-python3.11-docutils-0.17.1.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/build/docutils-0.17.1/test/package_unittest.py", line 102, in loadTestModules
       >     module = import_module(mod)
       >              ^^^^^^^^^^^^^^^^^^
       >   File "/build/docutils-0.17.1/test/package_unittest.py", line 133, in import_module
       >     mod = __import__(name)
       >           ^^^^^^^^^^^^^^^^
       >   File "/build/docutils-0.17.1/test/test_parsers/test_rst/test_directives/test_tables.py", line 67, in <module>
       >     null_bytes_exception = DocutilsTestSupport.exception_data(null_bytes)[0]
       >                            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^
       > TypeError: 'NoneType' object is not subscriptable
       For full logs, run 'nix log /nix/store/2yxv5mar2ccssh631vqxml7jva74mnjs-python3.11-docutils-0.17.1.drv'.
```

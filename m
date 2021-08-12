From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi-bin: 3.6.0 -> 3.9.0
Date: Thu, 12 Aug 2021 09:26:41 +0000
Message-ID: <131979.c897486600@nixpkgs.nixlore.dev>
In-Reply-To: <131979@nixpkgs.nixlore.dev>
References: <131979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131979#issuecomment-897486600
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semes latest Pulumi having an issue with 3.9.x can find libstdc++.so.6 is anybody having the same issue?
```
Diagnostics:                                                                                                           │Activating onFilesChange
  pulumi:pulumi:Stack (infra-devworkspace-main):                                                                       │Activating reloadSystemd
    warning: resource plugin gcp is expected to have version >=5.14.0, but has 5.13.0; the wrong version may be on your│ mudrii@nixos  ~  ossw                                                                                         1282ms
 path, or this may be a bug in the plugin                                                                              │warning: Git tree '/etc/nixos' is dirty
    error: an unhandled error occurred: Program exited with non-zero exit code: 1                                      │building the system configuration...
                                                                                                                       │warning: Git tree '/etc/nixos' is dirty
    Traceback (most recent call last):                                                                                 │updating GRUB 2 menu...
      File "/nix/store/7vl46g758zf3c05fswd2ciwx6nybmsrv-pulumi-3.9.0/bin/pulumi-language-python-exec", line 14, in <mod│activating the configuration...
ule>                                                                                                                   │setting up /etc...
        import pulumi                                                                                                  │reloading user units for mudrii...
      File "/nix/store/zk52v8kb14nlqhlwn24b2rrg0gi1widb-python3-3.9.4-env/lib/python3.9/site-packages/pulumi/__init__.p│setting up tmpfiles
y", line 33, in <module>                                                                                               │the following new units were started: nixos-auto-update.service
        from .config import (                                                                                          │ mudrii@nixos  ~                                                                                                 7.6s
      File "/nix/store/zk52v8kb14nlqhlwn24b2rrg0gi1widb-python3-3.9.4-env/lib/python3.9/site-packages/pulumi/config.py"│
, line 22, in <module>                                                                                                 │
        from . import log                                                                                              │
      File "/nix/store/zk52v8kb14nlqhlwn24b2rrg0gi1widb-python3-3.9.4-env/lib/python3.9/site-packages/pulumi/log.py", l│
ine 22, in <module>                                                                                                    │
        from .runtime.settings import get_engine                                                                       │
      File "/nix/store/zk52v8kb14nlqhlwn24b2rrg0gi1widb-python3-3.9.4-env/lib/python3.9/site-packages/pulumi/runtime/__│
init__.py", line 29, in <module>                                                                                       │
        from .mocks import (                                                                                           │
      File "/nix/store/zk52v8kb14nlqhlwn24b2rrg0gi1widb-python3-3.9.4-env/lib/python3.9/site-packages/pulumi/runtime/mo│
cks.py", line 24, in <module>                                                                                          │
        from . import rpc                                                                                              │
      File "/nix/store/zk52v8kb14nlqhlwn24b2rrg0gi1widb-python3-3.9.4-env/lib/python3.9/site-packages/pulumi/runtime/rp│
c.py", line 29, in <module>                                                                                            │
        from . import known_types, settings                                                                            │
      File "/nix/store/zk52v8kb14nlqhlwn24b2rrg0gi1widb-python3-3.9.4-env/lib/python3.9/site-packages/pulumi/runtime/se│
ttings.py", line 22, in <module>                                                                                       │
        import grpc                                                                                                    │
      File "/nix/store/zk52v8kb14nlqhlwn24b2rrg0gi1widb-python3-3.9.4-env/lib/python3.9/site-packages/grpc/__init__.py"│
, line 23, in <module>                                                                                                 │
        from grpc._cython import cygrpc as _cygrpc                                                                     │
    ImportError: /nix/store/gk42f59363p82rg2wv2mfy71jn5w4q4c-glibc-2.32-48/lib/libc.so.6: version `GLIBC_2.33' not foun│
d (required by /nix/store/lg104nh0szci8slz5z6494m457jm5y3p-gcc-10.3.0-lib/lib/libstdc++.so.6)                          │
    It looks like the Pulumi SDK has not been installed. Have you run pip install?                                     │
    If you are running in a virtualenv, you must run pip install -r requirements.txt from inside the virtualenv. 
```

From: "Ninja3047" <Ninja3047@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_{15,16,17}.lldb: broken, "ModuleNotFoundError: No module named 'lldb'"
Date: Thu, 09 Feb 2023 05:46:14 +0000
Message-ID: <166604.c1423669379@nixpkgs.nixlore.dev>
In-Reply-To: <166604@nixpkgs.nixlore.dev>
References: <166604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166604#issuecomment-1423669379
X-GitHub-Login: Ninja3047
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still seems to be an issue for `lldb_15`

```
PYTHONPATH=${PYTHONPATH:+':'$PYTHONPATH':'}
PYTHONPATH=${PYTHONPATH/':''/nix/store/fdxcc2gx0hz56ik22yv4awjvhacgni5d-lldb-15.0.7-lib/lib/python3.10/site-packages/'':'/':'}
PYTHONPATH='/nix/store/fdxcc2gx0hz56ik22yv4awjvhacgni5d-lldb-15.0.7-lib/lib/python3.10/site-packages/'$PYTHONPATH
PYTHONPATH=${PYTHONPATH#':'}
PYTHONPATH=${PYTHONPATH%':'}
export PYTHONPATH
```

the wrapper sets the `PYTHONPATH` to `/nix/store/fdxcc2gx0hz56ik22yv4awjvhacgni5d-lldb-15.0.7-lib/lib/python3.10/site-packages/`

which does not actually exist

The path it it should be looking for is `/nix/store/fdxcc2gx0hz56ik22yv4awjvhacgni5d-lldb-15.0.7-lib/lib/python3.10/site-packages/`. This directory has the following content.
```
total 712
dr-xr-xr-x 5 root root   4096 Dec 31  1969 .
dr-xr-xr-x 3 root root   4096 Dec 31  1969 ..
-r--r--r-- 2 root root   4032 Dec 31  1969 embedded_interpreter.py
dr-xr-xr-x 3 root root   4096 Dec 31  1969 formatters
-r--r--r-- 2 root root 700563 Dec 31  1969 __init__.py
lrwxrwxrwx 3 root root     30 Dec 31  1969 lldb-argdumper -> ../../../../bin/lldb-argdumper
lrwxrwxrwx 6 root root     19 Dec 31  1969 _lldb.cpython-310-x86_64-linux-gnu.so -> ../../../liblldb.so
dr-xr-xr-x 2 root root   4096 Dec 31  1969 plugins
dr-xr-xr-x 2 root root   4096 Dec 31  1969 utils
```

The symlink for ` _lldb.cpython-310-x86_64-linux-gnu.so` is broken and points to `/nix/store/y6i9rrhcp4y64y1zwlisg0d6z7hz7z4z-lldb-15.0.7/lib/liblldb.so`. The correct file is located at `/nix/store/fdxcc2gx0hz56ik22yv4awjvhacgni5d-lldb-15.0.7-lib/lib/liblldb.so`.

There seems to be some kind of mixup between `/nix/store/fdxcc2gx0hz56ik22yv4awjvhacgni5d-lldb-15.0.7-lib` and `/nix/store/y6i9rrhcp4y64y1zwlisg0d6z7hz7z4z-lldb-15.0.7`.

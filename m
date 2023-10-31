From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix multiple issues with lldb 15-17
Date: Tue, 31 Oct 2023 10:37:09 +0000
Message-ID: <252015.c1786949288@nixpkgs.nixlore.dev>
In-Reply-To: <252015@nixpkgs.nixlore.dev>
References: <252015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252015#issuecomment-1786949288
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that these changes fix the python import error message when starting lldb on my darwin system
```
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'lldb'
```
gone...

but I'm still stuck with
```
error: shell expansion failed (reason: could not get support executable directory for lldb-argdumper tool).
```
weird one, but probably entierly different issue and these canges are a step forward in improving the current horrible lldb experience. Hope this gets merges, looks like an easy request for changes to implement there.

EDIT: 4wiw, it's the lldb python package that has a broken symlink in it
```
> ls -l /nix/store/q394yscq32rri095xjwzaf8g92b7r81w-lldb-14.0.6-lib/lib/python3.11/site-packages/lldb/
total 688
-r--r--r-- 1 root nixbld 695990 Jan  1  1970 __init__.py
lrwxr-xr-x 1 root nixbld     22 Jan  1  1970 _lldb.cpython-311-darwin.so -> ../../../liblldb.dylib*
dr-xr-xr-x 5 root nixbld    160 Jan  1  1970 diagnose/
-r--r--r-- 1 root nixbld   4415 Jan  1  1970 embedded_interpreter.py
dr-xr-xr-x 9 root nixbld    288 Jan  1  1970 formatters/
lrwxr-xr-x 1 root nixbld     98 Jan  1  1970 lldb-argdumper -> ../../../../../../../tmp/nix-build-lldb-14.0.6.drv-0/lldb-src-14.0.6/lldb/build/bin/lldb-argdumper
dr-xr-xr-x 6 root nixbld    192 Jan  1  1970 macosx/
dr-xr-xr-x 4 root nixbld    128 Jan  1  1970 plugins/
dr-xr-xr-x 5 root nixbld    160 Jan  1  1970 utils/
```

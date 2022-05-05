From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapProgram should not move script files. instead, patch shebang lines
Date: Thu, 05 May 2022 17:22:36 +0000
Message-ID: <171689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171689
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix `wrapProgram` for some cases

ping wrapProgram contributors
@edolstra @4z3 @7c6f434c @ttuegel @zimbatm @mbakke @Profpatsch @abbradar @globin @ahmedtd @peti @FRidh @dezgeg @orivej @alyssais @tathougies @deliciouslytyped @chkno @Gabriel439 @talyz @xworld21 @ncfavier

based on https://github.com/NixOS/nixpkgs/pull/171424#issuecomment-1118283898

## current situation

say we have a `script.py` file

1\. [patchPythonScript](https://github.com/NixOS/nixpkgs/blob/ba059a3392f87820ed40f49c738cbe1902039cac/pkgs/development/interpreters/python/wrap-python.nix#L39) adds
```py
sys.argv[0] = "/nix/store/*/bin/script.py"
```
2\. [wrapProgram](https://github.com/NixOS/nixpkgs/blob/f6068f8d48be1b2fb58bb75940bee27ad9628443/pkgs/build-support/setup-hooks/make-wrapper.sh#L196) moves `script.py` to `.script.py-wrapped`

## benefits

this results in a good user experience
because often, the script name is derived from `sys.argv[0]`
and the user expects `script.py` not `.script.py-wrapped`

when the script wants to call itself, it should exec the bash wrapper `sys.argv[0]`
ideally, the script has no knowledge of the hidden `.script.py-wrapped` file

## problems

patching `sys.argv[0]` breaks some scripts, and throws a `SyntaxError`
```
  File "/nix/store/f6xz7a877cljh2ij1yhrfkd3flsqzp2i-xpra-4.0.6/bin/xpra", line 2
    export PATH='/nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/bin:/nix/store/...'${PATH:+':'}$PATH
           ^
SyntaxError: invalid syntax
```
... because python is trying to parse the bash script `script.py`
when it should parse the python script `.script.py-wrapped`

examples:

* django webserver `manage.py`. workaround: dont wrap the script = dont run wrapProgram
* xpra. [workaround](https://github.com/NixOS/nixpkgs/pull/171424): compensate wrapProgram by setting `sys.argv[0] = "/nix/store/*/bin/.script.py-wrapped"`
* nixpkgs issues: [python SyntaxError: invalid syntax](https://github.com/NixOS/nixpkgs/issues?q=python+SyntaxError%3A+invalid+syntax)

node throws
```
PATH=${PATH:+':'$PATH':'}
      ^

SyntaxError: Unexpected token '{'
```
perl throws
```
Scalar found where operator expected at .test.py.nixenv.sh line 1, near "':'$PATH"
	(Missing operator before $PATH?)
```
ruby throws
```
.test.py.nixenv.sh:1: `${' is not allowed as a global variable name
PATH=${PATH:+':'$PATH':'}
```
## solutions

### patch broken packages

aka the "conservative" solution

keep the `wrapProgram` strategy (move `script.py` to `.script.py-wrapped`)
and fix the rare cases where it breaks

problem: more work to maintain packages.
an ideal solution should always work (except upstream bugs)

benefit: wrapProgram treats scripts and binaries equally.
all are wrapped by bash scripts, which exec `.name-wrapped`

### patchPythonScript should keep sys.argv[0]

this will fix some scripts, and break other scripts

scripts that derive their name from `sys.argv[0]` now say `.name-wrapped`

### polyglot scripts

this is a nice trick that works with python scripts
```sh
#! /usr/bin/env bash
""":"
# bash
export PATH="/nix/store/xxx/bin:$PATH"
exec /nix/store/xxx/bin/python "$0"
"""
# python
print("hello")
```
problem: can break in rare cases, language-specific (ideal solution should be language-agnostic)

### nixenv

add a `nixenv` program, that works similar to `/usr/bin/env`

the python script `demo.py`
```py
#! /usr/bin/env -S python -u
import requests; requests.get("https://github.com/")
```
is patched to the python script `/nix/store/*/bin/demo.py`
```py
#! /nix/store/*/bin/nixenv -S /nix/store/*/bin/python -u
import requests; requests.get("https://github.com/")
```
by default, nixenv will load `/nix/store/*/bin/.demo.py.nixenv.sh`
which is the bash script from wrapProgram, minus the final `exec`

so, we only need to ...

* patch the shebang line of the original script `demo.py`
* add a special file `.demo.py.nixenv.sh` next to the original script

maybe add a symlink `.demo.py-wrapped` for backward compatibility

nested wrapping works by

* moving the previous env file to `.demo.py.nixenv.2.sh`
* in the new env file `.demo.py.nixenv.sh`, call `source .demo.py.nixenv.2.sh`

nixenv looks like
```sh
#! /usr/bin/env bash
# nixenv
arg="$1"
bin="$2"
if [ "${arg:0:2}" = "-S" ]; then
  set -- ${arg:2}
  args=("$@")
else
  args=("$arg")
fi
bin="$(realpath "$bin")"
dir="$(dirname "$bin")"
name="$(basename "$bin")"
env="$dir/.$name.nixenv.sh"
source "$env"
exec $@ "$bin"
```
nixenv (verbose)
```sh
#! /usr/bin/env bash

arg="$1" # string of arguments
bin="$2" # path to script. example: ./test.py

echo "nixenv: arg = $arg"

if [ "${arg:0:2}" = "-S" ]; then
  echo "nixenv: parsing args"
  set -- ${arg:2}
  args=("$@")
  for (( i=0; i < ${#args[@]}; i++ )); do
    echo "nixenv: [$i] = ${args[i]}"
  done
else
  args=("$arg")
fi

bin="$(realpath "$bin")"
dir="$(dirname "$bin")"
name="$(basename "$bin")"
env="$dir/.$name.nixenv.sh"

echo "nixenv: bin = $bin"
echo "nixenv: dir = $dir"
echo "nixenv: env = $env"

echo "nixenv: sourcing env"
source "$env"

echo "nixenv: exec: $@ $bin"
exec $@ "$bin"
```
test.py
```py
#! /tmp/nixenv/nixenv -S /nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-python3-3.9.12/bin/python3.9 -u

import site
import functools
functools.reduce(
  lambda k, p: site.addsitedir(p, k),
  ['/nix/store/r2fhwa0i43wah79yhpxzv0avp0a820nf-test-python-1/lib/python3.9/site-packages'],
  site._init_pathinfo()
);

import sys
print("sys.argv"); print(sys.argv)

import os
print("os.environ['PATH']"); print(os.environ['PATH'])
print("os.environ['PYTHONNOUSERSITE']"); print(os.environ['PYTHONNOUSERSITE'])
```
.test.py.nixenv.sh (generated by makeWrapper)
```sh
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/r2fhwa0i43wah79yhpxzv0avp0a820nf-test-python-1/bin'':'/':'}
PATH='/nix/store/r2fhwa0i43wah79yhpxzv0avp0a820nf-test-python-1/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-python3-3.9.12/bin'':'/':'}
PATH='/nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-python3-3.9.12/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
export PYTHONNOUSERSITE='true'
```
example output
```
$ ./test.py 
nixenv: arg = -S /nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-python3-3.9.12/bin/python3.9 -u
nixenv: parsing args
nixenv: [0] = /nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-python3-3.9.12/bin/python3.9
nixenv: [1] = -u
nixenv: bin = /tmp/nixenv/test.py
nixenv: dir = /tmp/nixenv
nixenv: env = /tmp/nixenv/.test.py.nixenv.sh
nixenv: sourcing env
nixenv: exec: /nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-python3-3.9.12/bin/python3.9 -u /tmp/nixenv/test.py
sys.argv
['/tmp/nixenv/test.py']
os.environ['PATH']
/nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-python3-3.9.12/bin:/nix/store/r2fhwa0i43wah79yhpxzv0avp0a820nf-test-python-1/bin:...
os.environ['PYTHONNOUSERSITE']
true
```
limitation on darwin:

> In Solaris- and Darwin-derived operating systems (such as macOS), the file specified by interpreter must be an executable binary and cannot itself be a script. (wikipedia: [Shebang](https://en.wikipedia.org/wiki/Shebang_(Unix)))

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171689

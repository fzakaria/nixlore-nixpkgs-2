From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: $shell conflicts with $SHELL under certain conditions: rename $shell in stdenv
Date: Tue, 02 Mar 2021 18:04:09 +0000
Message-ID: <114873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114873
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

There are situations where $shell (from stdenv) conflicts with $SHELL (from a regular environment). I bumped into this in an environment created with nix-shell: https://github.com/armijnhemel/binaryanalysis-ng/issues/68
where python's configparser module lowercases all environment variables and then barfs. It might be better to rename $shell to something else like $nixshell

**To Reproduce**
Steps to reproduce the behavior:

1. start a nix-shell
2. create a python script (python3):
```
import os
import configparser
blah = configparser.ConfigParser(os.environ)
```
3. run the script, for example as follows:
```
$ python3 /tmp/test.py 
Traceback (most recent call last):
  File "/tmp/test.py", line 3, in <module>
    blah = configparser.ConfigParser(os.environ)
  File "/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/lib/python3.8/configparser.py", line 639, in __init__
    self._read_defaults(defaults)
  File "/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/lib/python3.8/configparser.py", line 1219, in _read_defaults
    self.read_dict({self.default_section: defaults})
  File "/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/lib/python3.8/configparser.py", line 752, in read_dict
    raise DuplicateOptionError(section, key, source)
configparser.DuplicateOptionError: While reading from '<dict>': option 'shell' in section 'DEFAULT' already exists
```
**Expected behavior**

No crash should have happened.

**Additional context**

This is a bug that caught me by surprise. I would have expected that it would "just work'. Of course there is something to say for that Python's configparser module is wrong here, but there also doesn't seem to be a really good reason to have both $shell and $SHELL.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114873

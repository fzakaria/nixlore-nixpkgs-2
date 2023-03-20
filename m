From: "EmilioPeJu" <EmilioPeJu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python-ipmi
Date: Mon, 20 Mar 2023 23:19:15 +0000
Message-ID: <222260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222260
X-GitHub-Login: EmilioPeJu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. Run `nix build nixpkgs#python3Packages.python-ipmi`
(please note this is using the latest nixpkgs at this time: commit 4fabf060fa08c6a9276b9d9b96e6bf7e3cff8aab)

### Build log
```
error: builder for '/nix/store/67kpf7154j4bfzdn1241z1bjzrbqxwnx-python3.10-python-ipmi-0.5.4.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/nix/store/8zx4h7r5mn1b913hgi8rwjfynwg1wgdi-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/_distutils/cmd.py", line 305, in get_finalized_command
       >     cmd_obj.ensure_finalized()
       >   File "/nix/store/8zx4h7r5mn1b913hgi8rwjfynwg1wgdi-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/_distutils/cmd.py", line 111, in ensure_finalized
       >     self.finalize_options()
       >   File "/nix/store/8zx4h7r5mn1b913hgi8rwjfynwg1wgdi-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/command/egg_info.py", line 220, in finalize_options
       >     parsed_version = packaging.version.Version(self.egg_version)
       >   File "/nix/store/8zx4h7r5mn1b913hgi8rwjfynwg1wgdi-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/_vendor/packaging/version.py", line 197, in __init__
       >     raise InvalidVersion(f"Invalid version: '{version}'")
       > setuptools.extern.packaging.version.InvalidVersion: Invalid version: 'unknown'
       > /nix/store/pw17yc3mwmsci4jygwalj8ppg0drz31v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/67kpf7154j4bfzdn1241z1bjzrbqxwnx-python3.10-python-ipmi-0.5.4.drv'.
```

### Additional context

`setup.py` in `python-ipmi` expects to get the version from running the `git` command, given that the fetch phase removes `.git`, it can't, so version is set to `unknown`, which is what we see in the logs.

(Please note this issue doesn't depend on the target system, it will happen in all of them)

### Notify maintainers

Hi @fabaff , I think a possible fix could be using the post patch hook, for example:
```nix
postPatch = ''
  sed -i 's/version=version/version="${version}"/' setup.py
'';
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222260

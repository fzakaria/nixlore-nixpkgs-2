From: "jkozak" <jkozak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: userscripts in qutebrowser don't see full python environment
Date: Tue, 06 Dec 2022 08:56:53 +0000
Message-ID: <204752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204752
X-GitHub-Login: jkozak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A python userscript for `qutebrowser` does not have access to the full set of packages.

### Steps To Reproduce
1. create a userscript `~/.local/share/qutebrowser/userscripts/readability` containing
```python
!/usr/bin/env python3

import sys;print(sys.path)

import codecs, os
from readability.readability import Document

tmpfile=os.path.expanduser('~/.local/share/qutebrowser/userscripts/readability.html')
if not os.path.exists(os.path.dirname(tmpfile)):
    os.makedirs(os.path.dirname(tmpfile))

with codecs.open(os.environ['QUTE_HTML'], 'r', 'utf-8') as source:
    doc = Document(source.read())
    content = doc.summary().replace('<html>', '<html><head><title>%s</title></head>' % doc.title())

    with codecs.open(tmpfile, 'w', 'utf-8') as target:
        target.write('<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />')
        target.write(content)

    with open(os.environ['QUTE_FIFO'], 'w') as fifo:
        fifo.write('open -t %s' % tmpfile)
```2. install the `python310Packages.readability-lxml` package
3. invoke this userscript by the `qutebrowser` command
```
:spawn --userscript readability
```
4. this fails, examining the output with the `:process` command shows that the `readability` module was not found
5. invoking the script from the CLI also fails (unsurprisingly!) but it does find the module.
6. comparing the sys.path from the CLI run and the `qutebrowser` run shows that the latter is missing the path element `python3-3.10.8-env/lib/python3.10/site-packages` which does indeed contain the `readability-lxml` module.

### Expected behavior
userscript to be correctly invoked

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
jia:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.81, NixOS, 22.11 (Raccoon), 22.11.598.2d10e73416e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(jk): `""`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204752

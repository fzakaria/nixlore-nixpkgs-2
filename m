From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fava doesn't build on unstable
Date: Mon, 28 Jun 2021 23:24:26 +0000
Message-ID: <128570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128570
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nixos-unstable-small's `fava` package is broken:
```
error: builder for '/nix/store/n026mqzzcjfy23dkca6jzn23s4cwhzbz-fava-1.18.drv' failed with exit code 4;
       last 10 log lines:
       > pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > pytestCheckPhase
       > Executing pytestCheckPhase
       > ImportError while loading conftest '/build/fava-1.18/tests/conftest.py'.
       > tests/conftest.py:13: in <module>
       >     from fava.application import _load_file
       > /nix/store/bhsqikv5jnb8x9pc2yz3k8p0fnnvz1hr-fava-1.18/lib/python3.8/site-packages/fava/application.py:67: in <module>
       >     app.jinja_options["extensions"].append("jinja2.ext.do")
       > E   KeyError: 'extensions'
       For full logs, run 'nix log /nix/store/n026mqzzcjfy23dkca6jzn23s4cwhzbz-fava-1.18.drv'.
```
Seems related to beancount/fava#1295

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -f '<nixpkgs>' -iA fava -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/refs/heads/nixos-unstable-small.zip`

**Expected behavior**
Fava builds correctly

**Notify maintainers**

@bhipple

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- fava
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128570

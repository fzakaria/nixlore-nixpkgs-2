From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: moz-phab seems to miss `pip` dependency
Date: Thu, 26 May 2022 07:41:20 +0000
Message-ID: <174692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174692
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to login into mozilla phabricator using `moz-phab`. Here is my session:

```
$ moz-phab install-certificate
/nix/store/i8975rrrbaqcpxwk29dk78i8ckxwjbwa-python3.9-glean-sdk-44.0.0/lib/python3.9/site-packages/glean/__init__.py:37: Warning: glean_sdk expected glean_parser v5.0.1, found v5.1.2
  warnings.warn(
/nix/store/i8975rrrbaqcpxwk29dk78i8ckxwjbwa-python3.9-glean-sdk-44.0.0/lib/python3.9/site-packages/glean/__init__.py:37: Warning: glean_sdk expected glean_parser v5.0.1, found v5.1.2
  warnings.warn(
Upgrading to version 1.0.0
/nix/store/62va3ispxg0xp7vqzjpjwmalpv4iqp50-python3.9-setuptools-61.2.0/lib/python3.9/site-packages/setuptools/command/install.py:34: SetuptoolsDeprecationWarning: setup.py install is deprecated. Use build and pip and other standards-based tools.
  warnings.warn(
/nix/store/vzqny68wq33dcg4hkdala51n5vqhpnwc-python3-3.9.12/bin/python3.9: No module named pip
CommandError: command '/nix/store/vzqny68wq33dcg4hkdala51n5vqhpnwc-python3-3.9.12/bin/python3.9' failed to complete successfully
Run moz-phab again with '--trace' to show debugging output
```

As a workaround I tried to ass `pip` into environment:

```
$ nix-shell -p python3Packages.pip
$ $ moz-phab install-certificate
/nix/store/i8975rrrbaqcpxwk29dk78i8ckxwjbwa-python3.9-glean-sdk-44.0.0/lib/python3.9/site-packages/glean/__init__.py:37: Warning: glean_sdk expected glean_parser v5.0.1, found v5.1.2
  warnings.warn(
/nix/store/i8975rrrbaqcpxwk29dk78i8ckxwjbwa-python3.9-glean-sdk-44.0.0/lib/python3.9/site-packages/glean/__init__.py:37: Warning: glean_sdk expected glean_parser v5.0.1, found v5.1.2
  warnings.warn(
LOGIN TO PHABRICATOR
Open this page in your browser and login to Phabricator if necessary:

https://phabricator.services.mozilla.com/conduit/login/
...
```

Missing `pip` depend?

### Notify maintainers

@kvark 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.7, NixOS, 22.11 (Raccoon), 22.11pre380124.5ce6597eca7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220512_d354fc3`
 - channels(root): `"nixos"`
 - channels(slyfox): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174692

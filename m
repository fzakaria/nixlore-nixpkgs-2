From: "dklementowski" <dklementowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ansible dependency, python3.10-ttp-0.9.2.drv won't build on unstable
Date: Thu, 19 Jan 2023 17:07:31 +0000
Message-ID: <211612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211612
X-GitHub-Login: dklementowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *ansible* on unstable channel

### Build log
```
error: builder for '/nix/store/lfblh0d64yqsq7qn5y5ljddf9gnzl0rb-python3.10-ttp-0.9.2.drv' failed with exit code 1;
       last 10 log lines:
       > =============================== warnings summary ===============================
       > test/pytest/test_answers_and_docs.py:6747
       >   /build/source/test/pytest/test_answers_and_docs.py:6747: DeprecationWarning: invalid escape sequence '\s'
       >     template = """
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED test/pytest/test_ttp_parser_methods.py::test_get_template_method_nested_templates - FileNotFoundError: template.extend: failed load extend tag content at path:...
       > ====== 1 failed, 226 passed, 2 skipped, 23 deselected, 1 warning in 3.77s ======
       > /nix/store/chilfhdcsnmwjl7igrw26j1lrc0zar35-stdenv-linux/setup: line 1570: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/lfblh0d64yqsq7qn5y5ljddf9gnzl0rb-python3.10-ttp-0.9.2.drv'.
error: 1 dependencies of derivation '/nix/store/xj8ibk32dkysn46076sfkgzalvdcswmv-python3.10-ansible-7.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9mlvf1n2pn3zcn34y2ifh0h3jsg2bp22-python3.10-ansible-core-2.14.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v43b2kpdx49dy8mlg3h86wdlfkaxspzk-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w55n6d0faisn336099vg9hkr3c44x75g-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c6n8lxf8hb180chgv4y1dn8lq4x1s1jx-nixos-system-BigPC-23.05.20230115.6dccdc4.drv' failed to build
```

### Additional context
I'm new to Nix and I'm not completely sure if that isn't me doing something wrong, but I'm using flake and it builds fine on my current lock, which you can check out here https://github.com/dklementowski/nix-flake/blob/master/flake.lock

### Notify maintainers
Last change in the ttp module (which bumps it to 0.9.2 actually) was @mweinelt but as I said I'm new to Nix and not sure if that introduced the problem.

### Metadata
```console
-> % nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.17, NixOS, 23.05 (Stoat), 23.05.20230112.0f213d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - channels(dominik): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211612

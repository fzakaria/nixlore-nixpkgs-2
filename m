From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonRelaxDepsHook
Date: Tue, 07 Jun 2022 10:57:25 +0000
Message-ID: <176695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176695
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It looks like that the new `pythonRelaxDepsHook` is handling more that just the dependencies if there is name match.
 
### Steps To Reproduce

Use `pythonRelaxDepsHook` for a module that starts with the name of the module which should be handled by the hook, `pytest-*` and the constraint on `pytest` should be removed.

```bash
$ nix-build -A python310Packages.pytest-annotate
[...]
adding 'pytest_annotate-1.0.4.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
/build/pytest-annotate-1.0.4/dist /build/pytest-annotate-1.0.4
Bad wheel filename ''
[...]
```

I haven't investigated this further or with other combinations. It works fine if the constraints are removed with `sed` or `substituteInPlace`.

### Expected behavior
Only the dependencies should be touched.

### Notify maintainers

@thiagokokada

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.39, NixOS, 22.11 (Raccoon), 22.11pre381914.f1c167688a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176695

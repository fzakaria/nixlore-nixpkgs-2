From: "ssmendon" <ssmendon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ansible-lint: ModuleNotFoundError: No module named 'ruamel.yaml' when run
Date: Sat, 02 Sep 2023 17:46:26 +0000
Message-ID: <252984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252984
X-GitHub-Login: ssmendon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running ansible-lint fails with a ModuleNotFoundError for ruamel.yaml when using nixos-unstable.

### Steps To Reproduce
The minimal example for reproducing this seems to be:
```
[user@system:~]$ nix-shell --pure -p ansible-lint --run ansible-lint
Traceback (most recent call last):
  File "/nix/store/r5vgxn8y82zxhqz9mzgkncg10g9gax6h-ansible-lint-6.18.0/bin/.ansible-lint-wrapped", line 6, in <module>
    from ansiblelint.__main__ import _run_cli_entrypoint
  File "/nix/store/r5vgxn8y82zxhqz9mzgkncg10g9gax6h-ansible-lint-6.18.0/lib/python3.10/site-packages/ansiblelint/__main__.py", line 39, in <module>
    from ansiblelint import cli
  File "/nix/store/r5vgxn8y82zxhqz9mzgkncg10g9gax6h-ansible-lint-6.18.0/lib/python3.10/site-packages/ansiblelint/cli.py", line 29, in <module>
    from ansiblelint.yaml_utils import clean_json
  File "/nix/store/r5vgxn8y82zxhqz9mzgkncg10g9gax6h-ansible-lint-6.18.0/lib/python3.10/site-packages/ansiblelint/yaml_utils.py", line 15, in <module>
    import ruamel.yaml.events
ModuleNotFoundError: No module named 'ruamel.yaml'
```
### Expected behavior
The program should not fail with a ModuleNotFound exception.

### Notify maintainers

@sengaya

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0, NixOS, 23.11 (Tapir), 23.11pre521245.aa8aa7e2ea35`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252984

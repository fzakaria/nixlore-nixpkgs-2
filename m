From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.ansible-core: fix ansible-galaxy
Date: Tue, 29 Jun 2021 15:11:01 +0000
Message-ID: <128636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128636
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
```
$ ansible-galaxy collection install -r requirements.yml -p collections -vvv
ansible-galaxy [core 2.11.2]
  config file = REDACTED
  configured module search path = ['/Users/stephank/.ansible/plugins/modules', '/usr/share/ansible/plugins/modules']
  ansible python module location = /nix/store/ipn0x2skyksfmmqv3z4dkzff5jz1gxbm-python3.8-ansible-core-2.11.2/lib/python3.8/site-packages/ansible
  ansible collection location = REDACTED
  executable location = /nix/store/ipn0x2skyksfmmqv3z4dkzff5jz1gxbm-python3.8-ansible-core-2.11.2/bin/ansible-galaxy
  python version = 3.8.9 (default, May 27 2021, 03:09:34) [Clang 7.1.0 (tags/RELEASE_710/final)]
  jinja version = 2.11.3
  libyaml = True
Using REDACTED as config file
Reading requirement file at 'REDACTED/requirements.yml'
Starting galaxy collection install process
Process install dependency map
ERROR! Unexpected Exception, this is probably a bug: find_matches() got an unexpected keyword argument 'identifier'
the full traceback was:

Traceback (most recent call last):
  File "/nix/store/ipn0x2skyksfmmqv3z4dkzff5jz1gxbm-python3.8-ansible-core-2.11.2/bin/.ansible-galaxy-wrapped", line 136, in <module>
    exit_code = cli.run()
  File "/nix/store/ipn0x2skyksfmmqv3z4dkzff5jz1gxbm-python3.8-ansible-core-2.11.2/lib/python3.8/site-packages/ansible/cli/galaxy.py", line 552, in run
    return context.CLIARGS['func']()
  File "/nix/store/ipn0x2skyksfmmqv3z4dkzff5jz1gxbm-python3.8-ansible-core-2.11.2/lib/python3.8/site-packages/ansible/cli/galaxy.py", line 75, in method_wrapper
    return wrapped_method(*args, **kwargs)
  File "/nix/store/ipn0x2skyksfmmqv3z4dkzff5jz1gxbm-python3.8-ansible-core-2.11.2/lib/python3.8/site-packages/ansible/cli/galaxy.py", line 1186, in execute_install
    self._execute_install_collection(
  File "/nix/store/ipn0x2skyksfmmqv3z4dkzff5jz1gxbm-python3.8-ansible-core-2.11.2/lib/python3.8/site-packages/ansible/cli/galaxy.py", line 1213, in _execute_install_collection
    install_collections(
  File "/nix/store/ipn0x2skyksfmmqv3z4dkzff5jz1gxbm-python3.8-ansible-core-2.11.2/lib/python3.8/site-packages/ansible/galaxy/collection/__init__.py", line 511, in install_collections
    dependency_map = _resolve_depenency_map(
  File "/nix/store/ipn0x2skyksfmmqv3z4dkzff5jz1gxbm-python3.8-ansible-core-2.11.2/lib/python3.8/site-packages/ansible/galaxy/collection/__init__.py", line 1328, in _resolve_depenency_map
    return collection_dep_resolver.resolve(
  File "/nix/store/83fcrhal6dkci5gzm6f2kq69zzsrj1l8-python3.8-resolvelib-0.7.1/lib/python3.8/site-packages/resolvelib/resolvers.py", line 472, in resolve
    state = resolution.resolve(requirements, max_rounds=max_rounds)
  File "/nix/store/83fcrhal6dkci5gzm6f2kq69zzsrj1l8-python3.8-resolvelib-0.7.1/lib/python3.8/site-packages/resolvelib/resolvers.py", line 341, in resolve
    self._add_to_criteria(self.state.criteria, r, parent=None)
  File "/nix/store/83fcrhal6dkci5gzm6f2kq69zzsrj1l8-python3.8-resolvelib-0.7.1/lib/python3.8/site-packages/resolvelib/resolvers.py", line 147, in _add_to_criteria
    matches = self._p.find_matches(
TypeError: find_matches() got an unexpected keyword argument 'identifier'
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128636
base-commit: db6e089456cdddcd7e2c1d8dac37a505c797e8fa

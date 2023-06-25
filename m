From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nikola init fails: Permission denied: 'demo/conf.py'
Date: Sun, 25 Jun 2023 20:09:43 +0000
Message-ID: <239822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239822
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Following the documentation of Nikola to initialize a site fails.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p python311Packages.Nikola`
2. `cd $(mktemp -d)`
3.
```
[nix-shell:/run/user/1000/tmp.MVgBpVzWrf]$ nikola init --demo -q demo
[2023-06-25 21:59:18] INFO: init: A new site with example data has been created at demo.
[2023-06-25 21:59:18] INFO: init: See README.txt in that folder for more information.
Traceback (most recent call last):
  File "/nix/store/hyra2yk0l60z92w4lskq1yyzmvii6xml-python3.11-doit-0.36.0/lib/python3.11/site-packages/doit/doit_cmd.py", line 294, in run
    return command.parse_execute(args)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hyra2yk0l60z92w4lskq1yyzmvii6xml-python3.11-doit-0.36.0/lib/python3.11/site-packages/doit/cmd_base.py", line 150, in parse_execute
    return self.execute(params, args)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qb5n8x9x66832hg6yp8la6gb920m58lg-python3.11-nikola-8.2.4/lib/python3.11/site-packages/nikola/plugin_categories.py", line 148, in execute
    return self._execute(options, args)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qb5n8x9x66832hg6yp8la6gb920m58lg-python3.11-nikola-8.2.4/lib/python3.11/site-packages/nikola/plugins/command/init.py", line 525, in _execute
    self.create_configuration(target)
  File "/nix/store/qb5n8x9x66832hg6yp8la6gb920m58lg-python3.11-nikola-8.2.4/lib/python3.11/site-packages/nikola/plugins/command/init.py", line 285, in create_configuration
    with io.open(conf_path, 'w+', encoding='utf8') as fd:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
PermissionError: [Errno 13] Permission denied: 'demo/conf.py'
```
### Expected behavior
no error

### Additional context

Upstream issue: https://github.com/getnikola/nikola/issues/3606

### Notify maintainers

### Metadata

Using Nikola build from PR #239664, but was also the case at nixpkgs-19.09pre186574.88d9f776091 from 2019-07-28.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.5, NixOS, 22.11 (Raccoon), 22.11.4588.93fddcf640c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239822

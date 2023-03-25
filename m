From: "ingon" <ingon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Latest ansible fails to run with "unsupported locale setting"
Date: Sat, 25 Mar 2023 22:35:52 +0000
Message-ID: <223151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223151
X-GitHub-Login: ingon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running latest ansible results in the following error:
```
ERROR: Ansible could not initialize the preferred locale: unsupported locale setting
```

### Steps To Reproduce
Steps to reproduce the behavior:
```
$ nix-shell -p ansible

[nix-shell:~]$ ansible --version
ERROR: Ansible could not initialize the preferred locale: unsupported locale setting
```

### Expected behavior
Running older package version produces the correct behavior:
```
$ nix-shell -p ansible_2_13

[nix-shell:~]$ ansible --version
ansible [core 2.13.6]
  config file = /etc/ansible/ansible.cfg
  configured module search path = ['/home/xxx/.ansible/plugins/modules', '/usr/share/ansible/plugins/modules']
  ansible python module location = /nix/store/mj1nqkhh69ydmc2fmzivfxwkk9vylw6f-python3.10-ansible-core-2.13.6/lib/python3.10/site-packages/ansible
  ansible collection location = /home/xxx/.ansible/collections:/usr/share/ansible/collections
  executable location = /nix/store/mj1nqkhh69ydmc2fmzivfxwkk9vylw6f-python3.10-ansible-core-2.13.6/bin/ansible
  python version = 3.10.10 (main, Feb  7 2023, 12:19:31) [GCC 12.2.0]
  jinja version = 3.1.2
  libyaml = True
```

### Additional context
Add any other context about the problem here.

### Notify maintainers
@mweinelt 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/4l09rh46bvvp84d8xm879zrqkix4cyy1-nix-info
copying path '/nix/store/4l09rh46bvvp84d8xm879zrqkix4cyy1-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.102-1-MANJARO, Manjaro Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223151

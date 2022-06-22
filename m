From: "ajmasia" <ajmasia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Protonvpn-cli don't connect
Date: Wed, 22 Jun 2022 11:42:54 +0000
Message-ID: <178563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178563
X-GitHub-Login: ajmasia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Imposible connect to vpn

### Steps To Reproduce
Steps to reproduce the behavior:
1. install the package with home-manager 
2. log in your proton account
3. try to connect

### Expected behavior
Connect to a vpn 

### Additional context
Version: Proton VPN CLI v3.12.0 (protonvpn-nm-lib v3.10.0; proton-client v0.7.1)
Log error:
```python
Traceback (most recent call last):
  File "/nix/store/asmmczxwib8fkmnhyidrl7wfl0dzk57g-protonvpn-cli-3.12.0/lib/python3.9/site-packages/protonvpn_cli/cli_wrapper.py", line 277, in connect
    self.protonvpn.setup_connection(
  File "/nix/store/5scz60rbyq5zazgb8476wxvcw7s5q49i-python3.9-protonvpn-nm-lib-3.10.0/lib/python3.9/site-packages/protonvpn_nm_lib/api.py", line 158, in setup_connection
    self._env.connection_backend.setup(**data)
  File "/nix/store/5scz60rbyq5zazgb8476wxvcw7s5q49i-python3.9-protonvpn-nm-lib-3.10.0/lib/python3.9/site-packages/protonvpn_nm_lib/core/connection_backend/nm_client/nm_client.py", line 81, in setup
    self._pre_setup_connection(kwargs.get("entry_ip"))
  File "/nix/store/5scz60rbyq5zazgb8476wxvcw7s5q49i-python3.9-protonvpn-nm-lib-3.10.0/lib/python3.9/site-packages/protonvpn_nm_lib/core/connection_backend/nm_client/nm_client.py", line 233, in _pre_setup_connection
    ipv6_lp.manage(KillSwitchActionEnum.ENABLE)
  File "/nix/store/5scz60rbyq5zazgb8476wxvcw7s5q49i-python3.9-protonvpn-nm-lib-3.10.0/lib/python3.9/site-packages/protonvpn_nm_lib/core/killswitch/ipv6_leak_protection.py", line 62, in manage
    self.add_leak_protection()
  File "/nix/store/5scz60rbyq5zazgb8476wxvcw7s5q49i-python3.9-protonvpn-nm-lib-3.10.0/lib/python3.9/site-packages/protonvpn_nm_lib/core/killswitch/ipv6_leak_protection.py", line 100, in add_leak_protection
    self.run_subprocess(
  File "/nix/store/5scz60rbyq5zazgb8476wxvcw7s5q49i-python3.9-protonvpn-nm-lib-3.10.0/lib/python3.9/site-packages/protonvpn_nm_lib/core/killswitch/ipv6_leak_protection.py", line 178, in run_subprocess
    raise exception(exception_msg)
protonvpn_nm_lib.exceptions.EnableIPv6LeakProtectionError: Unable to add IPv6 leak protection connection/interface
```
### Notify maintainers
@wolfangaukang

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.93, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(ajmasia): `"home-manager-21.11, unstable-22.11pre386147.e0a42267f73"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178563

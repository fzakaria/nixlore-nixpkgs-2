From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: yubikey-manager
Date: Wed, 09 Aug 2023 19:27:27 +0000
Message-ID: <248180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248180
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Build log
```
warning: updating lock file '/etc/nixos/flake.lock':
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/5a8e9243812ba528000995b294292d3b5e120947' (2023-08-07)
  → 'github:NixOS/nixpkgs/41c7605718399dcfa53dd7083793b6ae3bc969ff' (2023-08-08)
$ nix-channel --update nixos
```
```
❯ nix-build '<nixpkgs>' -A yubikey-manager              
this derivation will be built:
  /nix/store/1gp0759l8412j54b15gw1f29y6zxwxpz-python3.10-yubikey-manager-5.1.1.drv
building '/nix/store/1gp0759l8412j54b15gw1f29y6zxwxpz-python3.10-yubikey-manager-5.1.1.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pip-build-hook
Using pipBuildPhase
Using pipShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
unpacking sources
unpacking source archive /nix/store/7yc18fshnjmb9qdrdjc8kda7z3sjnnbf-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/yubikit/yubiotp.py
patching sources
substituteStream(): WARNING: pattern 'fido2 = ">=0.9, <1.0"' doesn't match anything in file 'pyproject.toml'
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
Executing pipBuildPhase
Creating a wheel...
WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
Processing /build/source
  Running command Preparing metadata (pyproject.toml)
  Preparing metadata (pyproject.toml) ... done
Building wheels for collected packages: yubikey-manager
  Running command Building wheel for yubikey-manager (pyproject.toml)
  Building wheel for yubikey-manager (pyproject.toml) ... done
  Created wheel for yubikey-manager: filename=yubikey_manager-5.1.1-py3-none-any.whl size=175178 sha256=f49d0fc0549cbb7c1d3fd5094661cd25674a18ebf32bb68b0c5e8553cd8b380e
  Stored in directory: /build/pip-ephem-wheel-cache-l1zgpk1t/wheels/79/4b/9b/fc24941d75fdb959a71ee80195b2c89d6ae9389f9f0f80fb22
Successfully built yubikey-manager
Finished creating a wheel...
Finished executing pipBuildPhase
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./yubikey_manager-5.1.1-py3-none-any.whl
Requirement already satisfied: click<9.0,>=8.0 in /nix/store/scpriyvc9pn5zkccgds8ad53kv6d91l8-python3.10-click-8.1.6/lib/python3.10/site-packages (from yubikey-manager==5.1.1) (8.1.6)
ERROR: Could not find a version that satisfies the requirement keyring<24.0,>=23.4 (from yubikey-manager) (from versions: none)
ERROR: No matching distribution found for keyring<24.0,>=23.4

error: builder for '/nix/store/1gp0759l8412j54b15gw1f29y6zxwxpz-python3.10-yubikey-manager-5.1.1.drv' failed with exit code 1;
       last 10 log lines:
       > Finished creating a wheel...
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./yubikey_manager-5.1.1-py3-none-any.whl
       > Requirement already satisfied: click<9.0,>=8.0 in /nix/store/scpriyvc9pn5zkccgds8ad53kv6d91l8-python3.10-click-8.1.6/lib/python3.10/site-packages (from yubikey-manager==5.1.1) (8.1.6)
       > ERROR: Could not find a version that satisfies the requirement keyring<24.0,>=23.4 (from yubikey-manager) (from versions: none)
       > ERROR: No matching distribution found for keyring<24.0,>=23.4
       > 
       For full logs, run 'nix log /nix/store/1gp0759l8412j54b15gw1f29y6zxwxpz-python3.10-yubikey-manager-5.1.1.drv'.

```
### Notify maintainers

@NickCao
### Metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.43, NixOS, 23.11 (Tapir), 23.11.20230807.5a8e924`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248180

From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `vscode-extensions.ms-python.python` fails to build
Date: Sun, 22 Jan 2023 21:43:43 +0000
Message-ID: <212175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212175
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `vscode-extensions.ms-python.python`

### Build log
```
> nix build -L "github:NixOS/nixpkgs/cfb43ad7b941d9c3606fb35d91228da7ebddbfc5"\#vscode-extensions.ms-python.python
python3.10-jedi-language-server> Sourcing python-remove-tests-dir-hook
python3.10-jedi-language-server> Sourcing python-catch-conflicts-hook.sh
python3.10-jedi-language-server> Sourcing python-remove-bin-bytecode-hook.sh
python3.10-jedi-language-server> Sourcing pip-build-hook
python3.10-jedi-language-server> Using pipBuildPhase
python3.10-jedi-language-server> Using pipShellHook
python3.10-jedi-language-server> Sourcing pip-install-hook
python3.10-jedi-language-server> Using pipInstallPhase
python3.10-jedi-language-server> Sourcing python-imports-check-hook.sh
python3.10-jedi-language-server> Using pythonImportsCheckPhase
python3.10-jedi-language-server> Sourcing python-namespaces-hook
python3.10-jedi-language-server> Sourcing python-catch-conflicts-hook.sh
python3.10-jedi-language-server> Sourcing pytest-check-hook
python3.10-jedi-language-server> Using pytestCheckPhase
python3.10-jedi-language-server> unpacking sources
python3.10-jedi-language-server> unpacking source archive /nix/store/ahg859mn19r57xj2pkwm5pqqizrl9gbc-source
python3.10-jedi-language-server> source root is source
python3.10-jedi-language-server> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_data/symbol/symbol_test1.py
python3.10-jedi-language-server> patching sources
python3.10-jedi-language-server> configuring
python3.10-jedi-language-server> no configure script, doing nothing
python3.10-jedi-language-server> building
python3.10-jedi-language-server> Executing pipBuildPhase
python3.10-jedi-language-server> Creating a wheel...
python3.10-jedi-language-server> WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
python3.10-jedi-language-server> Processing /build/source
python3.10-jedi-language-server>   Running command Preparing metadata (pyproject.toml)
python3.10-jedi-language-server>   Preparing metadata (pyproject.toml) ... done
python3.10-jedi-language-server> Building wheels for collected packages: jedi-language-server
python3.10-jedi-language-server>   Running command Building wheel for jedi-language-server (pyproject.toml)
python3.10-jedi-language-server>   Building wheel for jedi-language-server (pyproject.toml) ... done
python3.10-jedi-language-server>   Created wheel for jedi-language-server: filename=jedi_language_server-0.40.0-py3-none-any.whl size=31749 sha256=e094284e3b8db32ebd57bf457e46a034c2993a996832446dfa053582d0d7c882
python3.10-jedi-language-server>   Stored in directory: /build/pip-ephem-wheel-cache-ssh5_q5k/wheels/79/4b/9b/fc24941d75fdb959a71ee80195b2c89d6ae9389f9f0f80fb22
python3.10-jedi-language-server> Successfully built jedi-language-server
python3.10-jedi-language-server> Finished creating a wheel...
python3.10-jedi-language-server> /build/source/dist /build/source
python3.10-jedi-language-server> Unpacking to: unpacked/jedi_language_server-0.40.0...OK
python3.10-jedi-language-server> Repacking wheel as ./jedi_language_server-0.40.0-py3-none-any.whl...OK
python3.10-jedi-language-server> /build/source
python3.10-jedi-language-server> Finished executing pipBuildPhase
python3.10-jedi-language-server> installing
python3.10-jedi-language-server> Executing pipInstallPhase
python3.10-jedi-language-server> /build/source/dist /build/source
python3.10-jedi-language-server> Processing ./jedi_language_server-0.40.0-py3-none-any.whl
python3.10-jedi-language-server> Requirement already satisfied: docstring-to-markdown<1.0.0 in /nix/store/fwyrwkvx09jk966pyjb2mssjvwjn6r6b-python3.10-docstring-to-markdown-0.11/lib/python3.10/site-packages (from jedi-language-server==0.40.0) (0.11)
python3.10-jedi-language-server> Requirement already satisfied: pydantic<2.0.0,>=1.9.1 in /nix/store/mvgqj7vgfibn4ddj8734wv6vnnk3pfmc-python3.10-pydantic-1.10.4/lib/python3.10/site-packages (from jedi-language-server==0.40.0) (1.10.4)
python3.10-jedi-language-server> ERROR: Could not find a version that satisfies the requirement lsprotocol>=2022.0.0a9 (from jedi-language-server) (from versions: none)
python3.10-jedi-language-server> ERROR: No matching distribution found for lsprotocol>=2022.0.0a9
python3.10-jedi-language-server>
error: builder for '/nix/store/asankkrhcf7gd7ycp9i9mbfbp2zfs55p-python3.10-jedi-language-server-0.40.0.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./jedi_language_server-0.40.0-py3-none-any.whl
       > Requirement already satisfied: docstring-to-markdown<1.0.0 in /nix/store/fwyrwkvx09jk966pyjb2mssjvwjn6r6b-python3.10-docstring-to-markdown-0.11/lib/python3.10/site-packages (from jedi-language-server==0.40.0) (0.11)
       > Requirement already satisfied: pydantic<2.0.0,>=1.9.1 in /nix/store/mvgqj7vgfibn4ddj8734wv6vnnk3pfmc-python3.10-pydantic-1.10.4/lib/python3.10/site-packages (from jedi-language-server==0.40.0) (1.10.4)
       > ERROR: Could not find a version that satisfies the requirement lsprotocol>=2022.0.0a9 (from jedi-language-server) (from versions: none)
       > ERROR: No matching distribution found for lsprotocol>=2022.0.0a9
       >
       For full logs, run 'nix log /nix/store/asankkrhcf7gd7ycp9i9mbfbp2zfs55p-python3.10-jedi-language-server-0.40.0.drv'.
error: 1 dependencies of derivation '/nix/store/gyaqib3j5k54m2y9fp3afgrszr7qbwfy-vscode-extension-ms-python-python-2022.19.13351014.drv' failed to build
```
### Additional context
First noticed on cfb43ad7b941d9c3606fb35d91228da7ebddbfc5

### Notify maintainers
@jraygauthier
@jfchevrette

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.89, NixOS, 23.05 (Stoat), 23.05.20230120.cfb43ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212175

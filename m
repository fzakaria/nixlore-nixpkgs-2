From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oscclip: init at 0.4.1
Date: Sat, 31 Dec 2022 09:25:31 +0000
Message-ID: <202587.c1368190450@nixpkgs.nixlore.dev>
In-Reply-To: <202587@nixpkgs.nixlore.dev>
References: <202587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202587#issuecomment-1368190450
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no idea what is the error in this PR, as the package seems to build correctly

To give a little more context, the package builds succesfully:
```
nixpkgs on  oscclip
❯ nix-build . --check -A oscclip                                      
checking outputs of '/nix/store/lvypwgbarp2ynaib5li71q9kfv5lmxd4-python3.10-oscclip-0.4.1.drv'...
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
unpacking sources
unpacking source archive /nix/store/j85fcliafgsa4rnzc6wkgavyrz589hyj-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/setup.cfg
patching sources
Removing path dependencies
Finished removing path dependencies
Removing git dependencies
Finished removing git dependencies
configuring
no configure script, doing nothing
building
Executing pipBuildPhase
Creating a wheel...
WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
Processing /build/source
  Running command Preparing metadata (pyproject.toml)
  Preparing metadata (pyproject.toml) ... done
Building wheels for collected packages: oscclip
  Running command Building wheel for oscclip (pyproject.toml)
  Building wheel for oscclip (pyproject.toml) ... done
  Created wheel for oscclip: filename=oscclip-0.4.1-py3-none-any.whl size=16157 sha256=78fbd81f1c2e93719b5f1765eb001edd69da64eb8155426763ac2ad86cc7c5f9
  Stored in directory: /build/pip-ephem-wheel-cache-5zowi0rz/wheels/79/4b/9b/fc24941d75fdb959a71ee80195b2c89d6ae9389f9f0f80fb22
Successfully built oscclip
Finished creating a wheel...
Finished executing pipBuildPhase
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./oscclip-0.4.1-py3-none-any.whl
Installing collected packages: oscclip
Successfully installed oscclip-0.4.1
/build/source
Finished executing pipInstallPhase
pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5zhxp5yw7j2zj2wwsnyc9554bmnsgisi-python3.10-oscclip-0.4.1
strip is /nix/store/wn31i3dzwahz6ccws8bs1nwyqrpgsvj7-gcc-wrapper-11.3.0/bin/strip
stripping (with command strip and flags -S) in  /nix/store/5zhxp5yw7j2zj2wwsnyc9554bmnsgisi-python3.10-oscclip-0.4.1/lib /nix/store/5zhxp5yw7j2zj2wwsnyc9554bmnsgisi-python3.10-oscclip-0.4.1/bin
patching script interpreter paths in /nix/store/5zhxp5yw7j2zj2wwsnyc9554bmnsgisi-python3.10-oscclip-0.4.1
checking for references to /build/ in /nix/store/5zhxp5yw7j2zj2wwsnyc9554bmnsgisi-python3.10-oscclip-0.4.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/qvn10r93rnhq71hwzac98zkhxj3vssi8-python3.10-oscclip-0.4.1-dist
strip is /nix/store/wn31i3dzwahz6ccws8bs1nwyqrpgsvj7-gcc-wrapper-11.3.0/bin/strip
patching script interpreter paths in /nix/store/qvn10r93rnhq71hwzac98zkhxj3vssi8-python3.10-oscclip-0.4.1-dist
checking for references to /build/ in /nix/store/qvn10r93rnhq71hwzac98zkhxj3vssi8-python3.10-oscclip-0.4.1-dist...
Rewriting #!/nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9/bin/python3.10 to #!/nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9
wrapping `/nix/store/5zhxp5yw7j2zj2wwsnyc9554bmnsgisi-python3.10-oscclip-0.4.1/bin/osc-copy'...
Rewriting #!/nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9/bin/python3.10 to #!/nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9
wrapping `/nix/store/5zhxp5yw7j2zj2wwsnyc9554bmnsgisi-python3.10-oscclip-0.4.1/bin/osc-paste'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
no Makefile or custom installCheckPhase, doing nothing
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
/nix/store/5zhxp5yw7j2zj2wwsnyc9554bmnsgisi-python3.10-oscclip-0.4.1
```

However, the `nixpkgs-review pr 202587` fails on some weird TOML error.
Full output: https://gist.github.com/GaetanLepage/a8dfa7b177cf0d7e3be7a51cb47b272f

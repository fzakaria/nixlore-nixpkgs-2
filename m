From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-interpreter: init at 0.1.2
Date: Sun, 10 Sep 2023 15:33:33 +0000
Message-ID: <254431.c1712844276@nixpkgs.nixlore.dev>
In-Reply-To: <254431@nixpkgs.nixlore.dev>
References: <254431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254431#issuecomment-1712844276
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alright, failure is the same on linux. It appears to be because nix is trying to install this package twice with different versions
```
4.drv'
litellm> Sourcing python-remove-tests-dir-hook
litellm> Sourcing python-catch-conflicts-hook.sh
litellm> Sourcing python-remove-bin-bytecode-hook.sh
litellm> Sourcing pypa-build-hook
litellm> Using pypaBuildPhase
litellm> Sourcing pypa-install-hook
litellm> Using pypaInstallPhase
litellm> Sourcing python-imports-check-hook.sh
litellm> Using pythonImportsCheckPhase
litellm> Sourcing python-namespaces-hook
litellm> Sourcing python-catch-conflicts-hook.sh
litellm> unpacking sources
litellm> unpacking source archive /nix/store/swjxpnnky2fcnjdk8nwzfvb6zni8v7kg-source
litellm> source root is source
litellm> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/pyproject.toml
litellm> patching sources
litellm> configuring
litellm> no configure script, doing nothing
litellm> building
litellm> Executing pypaBuildPhase
litellm> Creating a wheel...
litellm> * Getting build dependencies for wheel...
litellm> * Building wheel...
litellm> Successfully built litellm-0.1.584-py3-none-any.whl
litellm> Finished creating a wheel...
litellm> Finished executing pypaBuildPhase
litellm> installing
litellm> Executing pypaInstallPhase
litellm> Successfully installed litellm-0.1.401-py3-none-any.whl
litellm> Traceback (most recent call last):
litellm>   File "/nix/store/m4kmky8ay96qwyakxjmj1idcvrdmvb9k-python3-3.10.12/lib/python3
.10/runpy.py", line 196, in _run_module_as_main
litellm>     return _run_code(code, main_globals, None,
litellm>   File "/nix/store/m4kmky8ay96qwyakxjmj1idcvrdmvb9k-python3-3.10.12/lib/python3
.10/runpy.py", line 86, in _run_code
litellm>     exec(code, run_globals)
litellm>   File "/nix/store/l0fgaf81k8kwvs5s6nlhbc1kipl2qdj0-python3.10-installer-0.7.0/
litellm>     _main(sys.argv[1:], "python -m installer")
litellm>   File "/nix/store/l0fgaf81k8kwvs5s6nlhbc1kipl2qdj0-python3.10-installer-0.7.0/lib/python3.10/site-packages/installer/__main__.py", line 94, in _main
litellm>     installer.install(source, destination, {})
litellm>   File "/nix/store/l0fgaf81k8kwvs5s6nlhbc1kipl2qdj0-python3.10-installer-0.7.0/lib/python3.10/site-packages/installer/_core.py", line 109, in install
litellm>     record = destination.write_file(
litellm>   File "/nix/store/l0fgaf81k8kwvs5s6nlhbc1kipl2qdj0-python3.10-installer-0.7.0/lib/python3.10/site-packages/installer/destinations.py", line 207, in write_file
litellm>     return self.write_to_fs(scheme, path_, stream, is_executable)
litellm>   File "/nix/store/l0fgaf81k8kwvs5s6nlhbc1kipl2qdj0-python3.10-installer-0.7.0/lib/python3.10/site-packages/installer/destinations.py", line 167, in write_to_fs
litellm>     raise FileExistsError(message)
litellm> FileExistsError: File already exists: /nix/store/gq7a86sg8n10y2miqd23vcb8bb7agg5i-python3.10-litellm-0.1.584/lib/python3.10/site-packages/litellm/.DS_Store
```
not sure why.

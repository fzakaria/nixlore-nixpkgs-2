From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mypy: 1.3.0 -> 1.4.1
Date: Thu, 20 Jul 2023 22:13:15 +0000
Message-ID: <244567.c1644689017@nixpkgs.nixlore.dev>
In-Reply-To: <244567@nixpkgs.nixlore.dev>
References: <244567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244567#issuecomment-1644689017
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work for you? For me it fails as:

```
$ nix build --no-link github:NixOS/nixpkgs/pull/244567/merge#python310Packages.mypy -L
...
python3.10-mypy> Executing pipBuildPhase
python3.10-mypy> Creating a wheel...
python3.10-mypy> WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
python3.10-mypy> Processing /build/source
python3.10-mypy>   Running command Preparing metadata (pyproject.toml)
python3.10-mypy>   mypy/fastparse.py:223: error: Library stubs not installed for "typed_ast"  [import]
python3.10-mypy>   mypy/fastparse.py:223: note: Error code "import" not covered by "type: ignore" comment
python3.10-mypy>   mypy/fastparse.py:223: note: Hint: "python3 -m pip install types-typed-ast"
python3.10-mypy>   mypy/fastparse.py:223: note: (or run "mypy --install-types" to install all missing stub packages)
python3.10-mypy>   mypy/fastparse.py:223: note: See https://mypy.readthedocs.io/en/stable/running_mypy.html#missing-imports
python3.10-mypy>   error: subprocess-exited-with-error
python3.10-mypy>   × Preparing metadata (pyproject.toml) did not run successfully.
python3.10-mypy>   │ exit code: 1
python3.10-mypy>   ╰─> See above for output.
python3.10-mypy>   note: This error originates from a subprocess, and is likely not a problem with pip.
python3.10-mypy>   full command: /nix/store/a282mi66s8msrkn67kn0zbycc2kajdhp-python3-3.10.12/bin/python3.10 /nix/store/rn82klzdnnkzh5lm42zy05mp0bv63fj5-python3.10-pip-23.0.1/lib/python3.10/site-packages/pip/_vendor/pyproject_hooks/_in_process/_in_process.py prepare_metadata_for_build_wheel /build/tmpqmxy40lu
python3.10-mypy>   cwd: /build/source
python3.10-mypy>   Preparing metadata (pyproject.toml) ... error
python3.10-mypy> error: metadata-generation-failed
python3.10-mypy> × Encountered error while generating package metadata.
python3.10-mypy> ╰─> See above for output.
python3.10-mypy> note: This is an issue with the package mentioned above, not pip.
python3.10-mypy> hint: See above for details.
error: builder for '/nix/store/s81wjrf74m4wyd6zrawmfflz5dhdf5z7-python3.10-mypy-1.4.1.drv' failed with exit code 1;
```

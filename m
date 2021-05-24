From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix jupyterlab on darwin
Date: Mon, 24 May 2021 08:58:55 +0000
Message-ID: <124101.c846894869@nixpkgs.nixlore.dev>
In-Reply-To: <124101@nixpkgs.nixlore.dev>
References: <124101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124101#issuecomment-846894869
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you doing sandboxed builds? I'm on Mac 10.15 too and it is failing for me even on the latest master: bd249526ff5fdfa797673e8f42a99a97c9179c45

Here is an portion of the error log:

```
successfully installed jupyter-server-1.5.0
/private/tmp/nix-build-python3.9-jupyter_server-1.5.0.drv-0/jupyter_server-1.5.0
Finished executing pipInstallPhase
post-installation fixup
strip is /nix/store/9xawf09c90761xkxv8r1b55ja46x4wr3-cctools-binutils-darwin-949.0.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2rcq8wzjgkgfvb3zcqxfwkg7dyi8wn76-python3.9-jupyter_server-1.5.0/lib  /nix/store/2rcq8wzjgkgfvb3zcqxfwkg7dyi8wn76-python3.9-jupyter_server-1.5.0/bin
patching script interpreter paths in /nix/store/2rcq8wzjgkgfvb3zcqxfwkg7dyi8wn76-python3.9-jupyter_server-1.5.0
Rewriting #!/nix/store/dv0p8j60nqh7riq7fk9v5vf8kvbb2s90-python3-3.9.4/bin/python3.9 to #!/nix/store/dv0p8j60nqh7riq7fk9v5vf8kvbb2s90-python3-3.9.4
wrapping `/nix/store/2rcq8wzjgkgfvb3zcqxfwkg7dyi8wn76-python3.9-jupyter_server-1.5.0/bin/jupyter-server'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
no Makefile or custom installCheckPhase, doing nothing
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform darwin -- Python 3.9.4, pytest-6.2.3, py-1.10.0, pluggy-0.13.1
rootdir: /private/tmp/nix-build-python3.9-jupyter_server-1.5.0.drv-0/jupyter_server-1.5.0
plugins: tornasync-0.6.0.post2, anyio-0.0.0
collected 487 items / 47 deselected / 440 selected

jupyter_server/tests/test_config_manager.py .                            [  0%]
jupyter_server/tests/test_files.py EEEEEEE                               [  1%]
jupyter_server/tests/test_gateway.py EEEEEEE                             [  3%]
jupyter_server/tests/test_paths.py ..EEEE                                [  4%]
jupyter_server/tests/test_serialize.py ..                                [  5%]
```

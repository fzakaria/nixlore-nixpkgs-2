From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's ctypes broken on macOS Big Sur
Date: Tue, 09 Feb 2021 23:24:42 +0000
Message-ID: <105038.c776313037@nixpkgs.nixlore.dev>
In-Reply-To: <105038@nixpkgs.nixlore.dev>
References: <105038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105038#issuecomment-776313037
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a similar error when starting `jupyter lab` (which uses ctypes) on Big Sur (please forgive the ugly shell invocation):
```
% nix shell --expr '(builtins.getFlake "github:NixOS/nixpkgs/nixpkgs-unstable").legacyPackages.x86_64-darwin.python39.withPackages (ps: [ ps.jupyterlab ])' --impure -c jupyter-lab
Traceback (most recent call last):
  File "/nix/store/nzw8mizwzxxadhcwxfr1ldis8wabk50x-python3.9-jupyterlab-2.2.9/bin/.jupyter-lab-wrapped", line 6, in <module>
    from jupyterlab.labapp import main
  File "/nix/store/hvqz59hsvpsd7ljy58rr687z55dqfc7l-python3-3.9.1-env/lib/python3.9/site-packages/jupyterlab/labapp.py", line 14, in <module>
    from jupyterlab_server import slugify, WORKSPACE_EXTENSION
  File "/nix/store/hvqz59hsvpsd7ljy58rr687z55dqfc7l-python3-3.9.1-env/lib/python3.9/site-packages/jupyterlab_server/__init__.py", line 4, in <module>
    from .app import LabServerApp
  File "/nix/store/hvqz59hsvpsd7ljy58rr687z55dqfc7l-python3-3.9.1-env/lib/python3.9/site-packages/jupyterlab_server/app.py", line 9, in <module>
    from .server import ServerApp
  File "/nix/store/hvqz59hsvpsd7ljy58rr687z55dqfc7l-python3-3.9.1-env/lib/python3.9/site-packages/jupyterlab_server/server.py", line 20, in <module>
    from notebook.notebookapp import aliases, flags, NotebookApp as ServerApp
  File "/nix/store/hvqz59hsvpsd7ljy58rr687z55dqfc7l-python3-3.9.1-env/lib/python3.9/site-packages/notebook/notebookapp.py", line 86, in <module>
    from .services.contents.filemanager import FileContentsManager
  File "/nix/store/hvqz59hsvpsd7ljy58rr687z55dqfc7l-python3-3.9.1-env/lib/python3.9/site-packages/notebook/services/contents/filemanager.py", line 17, in <module>
    from send2trash import send2trash
  File "/nix/store/hvqz59hsvpsd7ljy58rr687z55dqfc7l-python3-3.9.1-env/lib/python3.9/site-packages/send2trash/__init__.py", line 12, in <module>
    from .plat_osx import send2trash
  File "/nix/store/hvqz59hsvpsd7ljy58rr687z55dqfc7l-python3-3.9.1-env/lib/python3.9/site-packages/send2trash/plat_osx.py", line 17, in <module>
    GetMacOSStatusCommentString = Foundation.GetMacOSStatusCommentString
  File "/nix/store/nvxkg44pcrijvqmv5m6inz36rf7zgshy-python3-3.9.1/lib/python3.9/ctypes/__init__.py", line 387, in __getattr__
    func = self.__getitem__(name)
  File "/nix/store/nvxkg44pcrijvqmv5m6inz36rf7zgshy-python3-3.9.1/lib/python3.9/ctypes/__init__.py", line 392, in __getitem__
    func = self._FuncPtr((name_or_ordinal, self))
AttributeError: dlsym(RTLD_DEFAULT, GetMacOSStatusCommentString): symbol not found
```
My guess is that it has something to do with the [patch](https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/pkgs/development/interpreters/python/cpython/3.9/no-ldconfig.patch) to ctypes being applied to all the python derivations.

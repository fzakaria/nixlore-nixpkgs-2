From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sage cannot start Jupyter notebook
Date: Sat, 16 Dec 2023 09:16:14 +0000
Message-ID: <258458.c1858770504@nixpkgs.nixlore.dev>
In-Reply-To: <258458@nixpkgs.nixlore.dev>
References: <258458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258458#issuecomment-1858770504
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a consequence of the `notebook` upgrade in [690e58e](https://github.com/NixOS/nixpkgs/commit/690e58e11de69953a1e76d0b9cc5f8caee63badd), I will see if there is an option better than waiting for [sagemath/sage#36129](https://github.com/sagemath/sage/pull/36129).

I tried overriding `notebook` back to `6.5.2`, which makes the `notebook.notebookapp` error disappear, but leads to another one:
```
Please wait while the Sage Jupyter Notebook server starts...
Traceback (most recent call last):
  File "/nix/store/5smz6dxvbnw8mrl88nhfzql1fjxzl8s2-python3-3.11.5-env/lib/python3.11/site-packages/notebook/traittypes.py", line 235, in _resolve_classes
    klass = self._resolve_string(klass)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5smz6dxvbnw8mrl88nhfzql1fjxzl8s2-python3-3.11.5-env/lib/python3.11/site-packages/traitlets/traitlets.py", line 2009, in _resolve_string
    return import_item(string)
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5smz6dxvbnw8mrl88nhfzql1fjxzl8s2-python3-3.11.5-env/lib/python3.11/site-packages/traitlets/utils/importstring.py", line 30, in import_item
    module = __import__(package, fromlist=[obj])
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named 'jupyter_server.contents'
```

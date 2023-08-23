From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pdf2docx init
Date: Wed, 23 Aug 2023 10:56:00 +0000
Message-ID: <250929.c1689749442@nixpkgs.nixlore.dev>
In-Reply-To: <250929@nixpkgs.nixlore.dev>
References: <250929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250929#issuecomment-1689749442
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same:
```
$  ./result/bin/pdf2docx gui
Traceback (most recent call last):
  File "/nix/store/7ld53yrnibj5wrirfvppdc5zb1vainw3-python3.10-pdf2docx-0.5.6/bin/.pdf2docx-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/7ld53yrnibj5wrirfvppdc5zb1vainw3-python3.10-pdf2docx-0.5.6/lib/python3.10/site-packages/pdf2docx/main.py", line 112, in main
    fire.Fire(PDF2DOCX)
  File "/nix/store/h9kcwd35p9f93afp1x46j3ykj9hkvwga-python3.10-fire-0.5.0/lib/python3.10/site-packages/fire/core.py", line 141, in Fire
    component_trace = _Fire(component, args, parsed_flag_args, context, name)
  File "/nix/store/h9kcwd35p9f93afp1x46j3ykj9hkvwga-python3.10-fire-0.5.0/lib/python3.10/site-packages/fire/core.py", line 475, in _Fire
    component, remaining_args = _CallAndUpdateTrace(
  File "/nix/store/h9kcwd35p9f93afp1x46j3ykj9hkvwga-python3.10-fire-0.5.0/lib/python3.10/site-packages/fire/core.py", line 691, in _CallAndUpdateTrace
    component = fn(*varargs, **kwargs)
  File "/nix/store/7ld53yrnibj5wrirfvppdc5zb1vainw3-python3.10-pdf2docx-0.5.6/lib/python3.10/site-packages/pdf2docx/main.py", line 103, in gui
    app = App(title='PDF_2_Docx Converter', width=500, height=600)
  File "/nix/store/7ld53yrnibj5wrirfvppdc5zb1vainw3-python3.10-pdf2docx-0.5.6/lib/python3.10/site-packages/pdf2docx/gui/App.py", line 19, in __init__
    self.iconbitmap(icon_path)
  File "/nix/store/wlxpsdzfvdanfzh704qmgyzb42qvy4fr-python3-3.10.12/lib/python3.10/tkinter/__init__.py", line 2109, in wm_iconbitmap
    return self.tk.call('wm', 'iconbitmap', self._w, bitmap)
_tkinter.TclError: bitmap "/nix/store/7ld53yrnibj5wrirfvppdc5zb1vainw3-python3.10-pdf2docx-0.5.6/lib/python3.10/site-packages/pdf2docx/gui/icon.ico" not defined
```
btw maybe this should be lifted to top-level instead of python3Packages, possibly with `toPythonApplication`.

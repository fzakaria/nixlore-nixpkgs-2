From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rich-cli: --pager does not work
Date: Sat, 21 Jan 2023 20:15:53 +0000
Message-ID: <211987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211987
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
Traceback (most recent call last):
  File "/nix/store/a3a7lldql51bm2cb57173mv9q0z12dh1-rich-cli-1.8.0/bin/.rich-wrapped", line 9, in <module>
    sys.exit(run())
  File "/nix/store/a3a7lldql51bm2cb57173mv9q0z12dh1-rich-cli-1.8.0/lib/python3.10/site-packages/rich_cli/__main__.py", line 935, in run
    main()
  File "/nix/store/whih1qwwfq8a4zyzx2kdnpjvwdr9b83k-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", line 1130, in __call__
    return self.main(*args, **kwargs)
  File "/nix/store/whih1qwwfq8a4zyzx2kdnpjvwdr9b83k-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", line 1055, in main
    rv = self.invoke(ctx)
  File "/nix/store/whih1qwwfq8a4zyzx2kdnpjvwdr9b83k-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", line 1404, in invoke
    return ctx.invoke(self.callback, **ctx.params)
  File "/nix/store/whih1qwwfq8a4zyzx2kdnpjvwdr9b83k-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", line 760, in invoke
    return __callback(*args, **kwargs)
  File "/nix/store/a3a7lldql51bm2cb57173mv9q0z12dh1-rich-cli-1.8.0/lib/python3.10/site-packages/rich_cli/__main__.py", line 704, in main
    from .pager import PagerApp, PagerRenderable
  File "/nix/store/a3a7lldql51bm2cb57173mv9q0z12dh1-rich-cli-1.8.0/lib/python3.10/site-packages/rich_cli/pager.py", line 10, in <module>
    from textual.widgets import ScrollView
  File "/nix/store/4qmbz4wlx2x8xqmylansqyy5fi5m2c3w-python3.10-textual-0.9.1/lib/python3.10/site-packages/textual/widgets/__init__.py", line 62, in __getattr__
    raise ImportError(f"Package 'textual.widgets' has no class '{widget_class}'")
ImportError: Package 'textual.widgets' has no class 'ScrollView'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#rich-cli`
2. `rich --pager README.md`

### Expected behavior
Rich starts its pager

### Notify maintainers
@joelkoen

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.3, NixOS, 23.05 (Stoat), 23.05.20230119.d7705c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos, nixpkgs"`
 - channels(anselmschueler): `""`
 - nixpkgs: `/nix/store/ci0324339l5i3x7q68vigpfcf1jicsgs-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211987

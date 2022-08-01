From: "fnxln" <fnxln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ValueError: Namespace Gtk not available - grapejuice 5.2.2 - NixosUnstable
Date: Mon, 01 Aug 2022 15:39:18 +0000
Message-ID: <184583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184583
X-GitHub-Login: fnxln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When u type grapejuice app or  grapejuice player you get the following error:
`ValueError: Namespace Gtk not available`

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-env -iA nixos.grapejuice`
2. `grapejuice app`

### Expected behavior
Grapejuice opens as normal

### Full log
```
[INFO] grapejuice/root:- The log file is stored at '~/.local/var/log/grapejuice/2022-08-01_12-15-03_grapejuice.log'
[INFO] grapejuice/common_prepare:- Using locale directory /nix/store/q2c8asxv9zz1im1icb8nqnd3pfbmar6r-grapejuice-5.2.2/share/locale
Fatal error: Namespace Gtk not available
Traceback (most recent call last):
  File "/nix/store/q2c8asxv9zz1im1icb8nqnd3pfbmar6r-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice/cli/main.py", line 182, in main
    cli()
  File "/nix/store/76sx92rcq1lxq0fg2v914h6ynfgrxmp0-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", line 1130, in __call__
    return self.main(*args, **kwargs)
  File "/nix/store/76sx92rcq1lxq0fg2v914h6ynfgrxmp0-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", line 1055, in main
    rv = self.invoke(ctx)
  File "/nix/store/76sx92rcq1lxq0fg2v914h6ynfgrxmp0-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", line 1657, in invoke
    return _process_result(sub_ctx.command.invoke(sub_ctx))
  File "/nix/store/76sx92rcq1lxq0fg2v914h6ynfgrxmp0-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", line 1404, in invoke
    return ctx.invoke(self.callback, **ctx.params)
  File "/nix/store/76sx92rcq1lxq0fg2v914h6ynfgrxmp0-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", line 760, in invoke
    return __callback(*args, **kwargs)
  File "/nix/store/q2c8asxv9zz1im1icb8nqnd3pfbmar6r-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice/cli/main.py", line 48, in app
    gtk_boot(player_main, gtk_main=False)
  File "/nix/store/q2c8asxv9zz1im1icb8nqnd3pfbmar6r-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice_common/gtk/gtk_util.py", line 16, in gtk_boot
    gi.require_version("Gtk", "3.0")
  File "/nix/store/d0m1mk1zbsjysrm1bq44087njrygnl7w-python3.10-pygobject-3.42.1/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/q2c8asxv9zz1im1icb8nqnd3pfbmar6r-grapejuice-5.2.2/bin/.grapejuice-wrapped", line 9, in <module>
    sys.exit(easy_install_main())
  File "/nix/store/q2c8asxv9zz1im1icb8nqnd3pfbmar6r-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice/cli/main.py", line 191, in easy_install_main
    main()
  File "/nix/store/q2c8asxv9zz1im1icb8nqnd3pfbmar6r-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice/cli/main.py", line 185, in main
    handle_fatal_error(e)
  File "/nix/store/q2c8asxv9zz1im1icb8nqnd3pfbmar6r-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice/cli/cli_common.py", line 17, in handle_fatal_error
    gtk_boot(make_exception_window)
  File "/nix/store/q2c8asxv9zz1im1icb8nqnd3pfbmar6r-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice_common/gtk/gtk_util.py", line 16, in gtk_boot
    gi.require_version("Gtk", "3.0")
  File "/nix/store/d0m1mk1zbsjysrm1bq44087njrygnl7w-python3.10-pygobject-3.42.1/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
[INFO] grapejuice/grapejuice_common.wine.wineprefix_core_control:- Closing fds
```
### Notify maintainers
@Artturin

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.11-xanmod1, NixOS, 22.11 (Raccoon), 22.11pre396318.7b9be38c725`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(lin): `"home-manager-22.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184583

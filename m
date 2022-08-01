From: "fnxln" <fnxln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ValueError: Namespace Gtk not available - grapejuice 5.2.2 - NixosUnstable
Date: Mon, 01 Aug 2022 23:38:53 +0000
Message-ID: <184583.c1201843921@nixpkgs.nixlore.dev>
In-Reply-To: <184583@nixpkgs.nixlore.dev>
References: <184583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184583#issuecomment-1201843921
X-GitHub-Login: fnxln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding gtk3 to  buildInputs results in the app opening but results in the following error
```
Traceback (most recent call last):
  File "/nix/store/fxmg8gc0hj2n4dp90crlr7wpcqdajw3g-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice/cli/main.py", [REDACTED]e 182, in main
    cli()
  File "/nix/store/76sx92rcq1lxq0fg2v914h6ynfgrxmp0-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", [REDACTED]e 1130, in __call__
    return self.main(*args, **kwargs)
  File "/nix/store/76sx92rcq1lxq0fg2v914h6ynfgrxmp0-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", [REDACTED]e 1055, in main
    rv = self.invoke(ctx)
  File "/nix/store/76sx92rcq1lxq0fg2v914h6ynfgrxmp0-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", [REDACTED]e 1657, in invoke
    return _process_result(sub_ctx.command.invoke(sub_ctx))
  File "/nix/store/76sx92rcq1lxq0fg2v914h6ynfgrxmp0-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", [REDACTED]e 1404, in invoke
    return ctx.invoke(self.callback, **ctx.params)
  File "/nix/store/76sx92rcq1lxq0fg2v914h6ynfgrxmp0-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", [REDACTED]e 760, in invoke
    return __callback(*args, **kwargs)
  File "/nix/store/fxmg8gc0hj2n4dp90crlr7wpcqdajw3g-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice/cli/main.py", [REDACTED]e 48, in app
    gtk_boot(player_main, gtk_main=False)
  File "/nix/store/fxmg8gc0hj2n4dp90crlr7wpcqdajw3g-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice_common/gtk/gtk_util.py", [REDACTED]e 25, in gtk_boot
    main_function(*args, **kwargs)
  File "/nix/store/fxmg8gc0hj2n4dp90crlr7wpcqdajw3g-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice/cli/main.py", [REDACTED]e 46, in player_main
    dbus_connection().launch_app(prefix.configuration.id)
  File "/nix/store/fxmg8gc0hj2n4dp90crlr7wpcqdajw3g-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice_common/ipc/no_daemon_connection.py", [REDACTED]e 34, in launch_app
    _with_prefix_id(prefix_id, lambda prefix: prefix.roblox.launch_app())
  File "/nix/store/fxmg8gc0hj2n4dp90crlr7wpcqdajw3g-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice_common/ipc/no_daemon_connection.py", [REDACTED]e 19, in _with_prefix_id
    prefix.roblox.install_roblox(post_install_function=lambda: cb(prefix))
  File "/nix/store/fxmg8gc0hj2n4dp90crlr7wpcqdajw3g-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice_common/wine/wineprefix_roblox.py", [REDACTED]e 57, in install_roblox
    self._core_control.create_prefix()
  File "/nix/store/fxmg8gc0hj2n4dp90crlr7wpcqdajw3g-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice_common/wine/wineprefix_core_control.py", [REDACTED]e 442, in create_prefix
    self.configure_prefix()
  File "/nix/store/fxmg8gc0hj2n4dp90crlr7wpcqdajw3g-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice_common/wine/wineprefix_core_control.py", [REDACTED]e 438, in configure_prefix
    self.disable_mime_associations()
  File "/nix/store/fxmg8gc0hj2n4dp90crlr7wpcqdajw3g-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice_common/wine/wineprefix_core_control.py", [REDACTED]e 425, in disable_mime_associations
    self.load_registry_file(paths.assets_directory() / "disable_mime_assoc.reg")
  File "/nix/store/fxmg8gc0hj2n4dp90crlr7wpcqdajw3g-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice_common/wine/wineprefix_core_control.py", [REDACTED]e 388, in load_registry_file
    self.prepare_for_launch()
  File "/nix/store/fxmg8gc0hj2n4dp90crlr7wpcqdajw3g-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice_common/wine/wineprefix_core_control.py", [REDACTED]e 365, in prepare_for_launch
    wine_bin_string = str(self.wine_bin)
  File "/nix/store/fxmg8gc0hj2n4dp90crlr7wpcqdajw3g-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice_common/wine/wineprefix_core_control.py", [REDACTED]e 275, in wine_bin
    return self.wine_home / "bin"
  File "/nix/store/fxmg8gc0hj2n4dp90crlr7wpcqdajw3g-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice_common/wine/wineprefix_core_control.py", [REDACTED]e 251, in wine_home
    raise WineHomeInvalid(home_path, "The Wine home doesn't exist")
grapejuice_common.errors.WineHomeInvalid: Wine home path is invalid:
Wine home '/nix/store/3jwkxxn84frh11m2g513z94p6c4rss5a-wine-wow-7.13' is invalid! The Wine home doesn't exist.
```

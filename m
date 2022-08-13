From: "alciono" <alciono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZIM not building on NIXOS unstable 22.11pre398861.36cc29d837e (Raccoon)
Date: Sat, 13 Aug 2022 13:48:35 +0000
Message-ID: <186451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186451
X-GitHub-Login: alciono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

sudo nix-channel --update
nixos-rebuild switch

### Build log
Traceback (most recent call last):
  File "/build/zim-0.74.2/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 25, in <module>
    import makeman # helper script
  File "/build/zim-0.74.2/makeman.py", line 13, in <module>
    from zim.main import HelpCommand
  File "/build/zim-0.74.2/zim/main/__init__.py", line 31, in <module>
    from zim.notebook import Notebook, Path, \
  File "/build/zim-0.74.2/zim/notebook/__init__.py", line 43, in <module>
    from .info import NotebookInfo, NotebookInfoList, \
  File "/build/zim-0.74.2/zim/notebook/info.py", line 19, in <module>
    from .notebook import NotebookConfig, _resolve_relative_config
  File "/build/zim-0.74.2/zim/notebook/notebook.py", line 17, in <module>
    import zim.templates
  File "/build/zim-0.74.2/zim/templates/__init__.py", line 61, in <module>
    from zim.templates.functions import build_template_functions
  File "/build/zim-0.74.2/zim/templates/functions.py", line 24, in <module>
    from zim.formats.html import html_encode
  File "/build/zim-0.74.2/zim/formats/__init__.py", line 78, in <module>
    from zim.plugins import PluginManager
  File "/build/zim-0.74.2/zim/plugins/__init__.py", line 51, in <module>
    from zim.actions import hasaction, get_actions
  File "/build/zim-0.74.2/zim/actions.py", line 73, in <module>
    PRIMARY_MODIFIER_MASK = _get_modifier_mask()
  File "/build/zim-0.74.2/zim/actions.py", line 68, in _get_modifier_mask
    assert Gtk
AssertionError
error: builder for '/nix/store/qvn6yxkgldm4idrdipsm7iy14yq35j80-zim-0.74.2.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/792pgp4xzfj0c8miff5gp6pf997zxn8l-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/anw5qfbacnqhf727l51sclarz4wngb68-nixos-system-bx26-22.11pre399594.c4a0efdd5a7.drv' failed to build

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.11 (Raccoon), 22.11pre398861.36cc29d837e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(k): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186451

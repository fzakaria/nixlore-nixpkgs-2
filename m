From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nicotine-plus broken
Date: Fri, 05 Aug 2022 05:26:50 +0000
Message-ID: <185178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185178
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Nicotine+ doesn't launch anymore.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs/d20fae6ff891ea01ed21bd8aac372670b0851ca0#nicotine-plus` (latest master at the time of writing)

### Additional context
```sh
❯ nix run nixpkgs/d20fae6ff891ea01ed21bd8aac372670b0851ca0#nicotine-plus
/nix/store/gipin543iy3insvp27jp1f4cycjcsm1h-python3.10-pygobject-3.42.2/lib/python3.10/site-packages/gi/overrides/Gdk.py:438: Warning: invalid cast from 'GIOModule' to 'GTypeModule'
  initialized, argv = Gdk.init_check(sys.argv)
/nix/store/gipin543iy3insvp27jp1f4cycjcsm1h-python3.10-pygobject-3.42.2/lib/python3.10/site-packages/gi/overrides/Gdk.py:438: Warning: g_type_module_use: assertion 'G_IS_TYPE_MODULE (module)' failed
  initialized, argv = Gdk.init_check(sys.argv)
**
dconf:ERROR:../gsettings/dconfsettingsbackend.c:215:g_io_module_unload: code should not be reached
Bail out! dconf:ERROR:../gsettings/dconfsettingsbackend.c:215:g_io_module_unload: code should not be reached
Fatal Python error: Aborted

Current thread 0x00007f8f3a7ee740 (most recent call first):
  File "/nix/store/gipin543iy3insvp27jp1f4cycjcsm1h-python3.10-pygobject-3.42.2/lib/python3.10/site-packages/gi/overrides/Gdk.py", line 438 in <module>
  File "<frozen importlib._bootstrap>", line 241 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 883 in exec_module
  File "<frozen importlib._bootstrap>", line 688 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1006 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1027 in _find_and_load
  File "<frozen importlib._bootstrap>", line 1050 in _gcd_import
  File "/nix/store/rc9cz7z4qlgmsbwvpw2acig5g2rdws46-python3-3.10.5/lib/python3.10/importlib/__init__.py", line 126 in import_module
  File "/nix/store/gipin543iy3insvp27jp1f4cycjcsm1h-python3.10-pygobject-3.42.2/lib/python3.10/site-packages/gi/overrides/__init__.py", line 118 in load_overrides
  File "/nix/store/gipin543iy3insvp27jp1f4cycjcsm1h-python3.10-pygobject-3.42.2/lib/python3.10/site-packages/gi/importer.py", line 150 in load_module
  File "<frozen importlib._bootstrap>", line 632 in _load_backward_compatible
  File "<frozen importlib._bootstrap>", line 672 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1006 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1027 in _find_and_load
  File "<frozen importlib._bootstrap>", line 1050 in _gcd_import
  File "/nix/store/rc9cz7z4qlgmsbwvpw2acig5g2rdws46-python3-3.10.5/lib/python3.10/importlib/__init__.py", line 126 in import_module
  File "/nix/store/gipin543iy3insvp27jp1f4cycjcsm1h-python3.10-pygobject-3.42.2/lib/python3.10/site-packages/gi/importer.py", line 149 in load_module
  File "<frozen importlib._bootstrap>", line 632 in _load_backward_compatible
  File "<frozen importlib._bootstrap>", line 672 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1006 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1027 in _find_and_load
  File "<frozen importlib._bootstrap>", line 241 in _call_with_frames_removed
  File "<frozen importlib._bootstrap>", line 1078 in _handle_fromlist
  File "/nix/store/qbf5r9k4j3512s9d5n1d11f60mhq8zh2-nicotine-plus-3.2.2/lib/python3.10/site-packages/pynicotine/gtkgui/__init__.py", line 45 in check_gui_dependencies
  File "/nix/store/qbf5r9k4j3512s9d5n1d11f60mhq8zh2-nicotine-plus-3.2.2/lib/python3.10/site-packages/pynicotine/gtkgui/__init__.py", line 73 in run_gui
  File "/nix/store/qbf5r9k4j3512s9d5n1d11f60mhq8zh2-nicotine-plus-3.2.2/lib/python3.10/site-packages/pynicotine/__init__.py", line 237 in run
  File "/nix/store/qbf5r9k4j3512s9d5n1d11f60mhq8zh2-nicotine-plus-3.2.2/bin/..nicotine-wrapped-wrapped", line 35 in load_module
  File "/nix/store/qbf5r9k4j3512s9d5n1d11f60mhq8zh2-nicotine-plus-3.2.2/bin/..nicotine-wrapped-wrapped", line 39 in <module>

Extension modules: gi._gi, cairo._cairo, gi._gi_cairo (total: 3)
```
### Notify maintainers

@ehmry @klntsky
also pinging @azahi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.10-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20220803.168d1c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(wyndon): `""`
 - nixpkgs: `/nix/store/xsqw5wd5lqgjz3z752zbnywp8zjxv4nw-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185178

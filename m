From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rare fails at runtime
Date: Fri, 04 Nov 2022 17:43:34 +0000
Message-ID: <199544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199544
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

on nixpkgs-unstable, rare fails to start

### Steps To Reproduce

1. `nix-shell -p rare`
2. `rare`

### Expected behavior

should display a GUI

### Additional context
```
$ rare
Traceback (most recent call last):
  File "/nix/store/pwkh2p8pd4qbizrbqjw87s4r1jc8r7ma-rare-1.9.2/bin/.rare-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/pwkh2p8pd4qbizrbqjw87s4r1jc8r7ma-rare-1.9.2/lib/python3.10/site-packages/rare/__main__.py", line 104, in main
    from rare.app import start
  File "/nix/store/pwkh2p8pd4qbizrbqjw87s4r1jc8r7ma-rare-1.9.2/lib/python3.10/site-packages/rare/app.py", line 15, in <module>
    from rare.components.dialogs.launch_dialog import LaunchDialog
  File "/nix/store/pwkh2p8pd4qbizrbqjw87s4r1jc8r7ma-rare-1.9.2/lib/python3.10/site-packages/rare/components/dialogs/launch_dialog.py", line 10, in <module>
    from rare.components.dialogs.login import LoginDialog
  File "/nix/store/pwkh2p8pd4qbizrbqjw87s4r1jc8r7ma-rare-1.9.2/lib/python3.10/site-packages/rare/components/dialogs/login/__init__.py", line 13, in <module>
    from .import_login import ImportLogin
  File "/nix/store/pwkh2p8pd4qbizrbqjw87s4r1jc8r7ma-rare-1.9.2/lib/python3.10/site-packages/rare/components/dialogs/login/import_login.py", line 8, in <module>
    from legendary.utils.wine_helpers import read_registry, get_shell_folders
ModuleNotFoundError: No module named 'legendary.utils.wine_helpers'
```
### Notify maintainers

@WolfangAukang

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.6, NixOS, 22.11 (Raccoon), 22.11.20221103.a2a7775`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/store/brqf6qdrsq5s3k0siv47wbgrgz1i9dxz-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199544

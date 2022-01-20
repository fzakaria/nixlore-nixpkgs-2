From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonvpn-gui: 1.4.1 -> 1.7.0
Date: Thu, 20 Jan 2022 14:32:50 +0000
Message-ID: <155579.c1017570413@nixpkgs.nixlore.dev>
In-Reply-To: <155579@nixpkgs.nixlore.dev>
References: <155579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155579#issuecomment-1017570413
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't run this one:
```
[nix-shell:~/.cache/nixpkgs-review/pr-155579]$ ./results/protonvpn-gui/bin/protonvpn
Traceback (most recent call last):
  File "/nix/store/f8s6nj4c0vp78a6v76bqb7jzypg9cz09-protonvpn-linux-gui-1.7.0/bin/..protonvpn-wrapped-wrapped", line 6, in <module>
    from protonvpn_gui.main import main
  File "/nix/store/f8s6nj4c0vp78a6v76bqb7jzypg9cz09-protonvpn-linux-gui-1.7.0/lib/python3.9/site-packages/protonvpn_gui/main.py", line 23, in <module>
    from .view.dashboard import DashboardView
  File "/nix/store/f8s6nj4c0vp78a6v76bqb7jzypg9cz09-protonvpn-linux-gui-1.7.0/lib/python3.9/site-packages/protonvpn_gui/view/dashboard.py", line 18, in <module>
    from ..view_model.dataclass.dashboard import (ConnectedToVPNInfo, ConnectError,
  File "/nix/store/f8s6nj4c0vp78a6v76bqb7jzypg9cz09-protonvpn-linux-gui-1.7.0/lib/python3.9/site-packages/protonvpn_gui/view_model/__init__.py", line 1, in <module>
    from .dashboard import DashboardViewModel
  File "/nix/store/f8s6nj4c0vp78a6v76bqb7jzypg9cz09-protonvpn-linux-gui-1.7.0/lib/python3.9/site-packages/protonvpn_gui/view_model/dashboard.py", line 3, in <module>
    from protonvpn_nm_lib.enums import (ConnectionMetadataEnum,
ImportError: cannot import name 'NotificationEnum' from 'protonvpn_nm_lib.enums' (/nix/store/bxmcsqs3sxp6g8b82bc0vdynfaf2mkxn-python3.9-protonvpn-nm-lib-3.5.0/lib/python3.9/site-packages/protonvpn_nm_lib/enums.py)
```
It depends on the new version of `protonvpn_nm_lib` (currently on Nixpkgs on 3.5.0, on GitHub it is on version 3.7.0)

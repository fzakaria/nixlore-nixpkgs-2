From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.proton-client: 0.7.0 -> 0.7.1
Date: Thu, 20 Jan 2022 15:19:32 +0000
Message-ID: <155793.c1017615174@nixpkgs.nixlore.dev>
In-Reply-To: <155793@nixpkgs.nixlore.dev>
References: <155793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155793#issuecomment-1017615174
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build crashes for main dependency protonvpn-gui:
```
[nix-shell:~/.cache/nixpkgs-review/pr-155793]$ ./results/protonvpn-gui/bin/protonvpn
Traceback (most recent call last):
  File "/nix/store/7cyvp13f9xkkk2jg0bmqpv2g4v6ygh4d-protonvpn-linux-gui-1.4.1/bin/..protonvpn-wrapped-wrapped", line 6, in <module>
    from protonvpn_gui.main import main
  File "/nix/store/7cyvp13f9xkkk2jg0bmqpv2g4v6ygh4d-protonvpn-linux-gui-1.4.1/lib/python3.9/site-packages/protonvpn_gui/main.py", line 27, in <module>
    from .view.dashboard import DashboardView
  File "/nix/store/7cyvp13f9xkkk2jg0bmqpv2g4v6ygh4d-protonvpn-linux-gui-1.4.1/lib/python3.9/site-packages/protonvpn_gui/view/dashboard.py", line 26, in <module>
    from .server_list import ServerListView
  File "/nix/store/7cyvp13f9xkkk2jg0bmqpv2g4v6ygh4d-protonvpn-linux-gui-1.4.1/lib/python3.9/site-packages/protonvpn_gui/view/server_list.py", line 4, in <module>
    from .server_list_components.non_secure_core_server_list_view import NoneSecureCoreListView
  File "/nix/store/7cyvp13f9xkkk2jg0bmqpv2g4v6ygh4d-protonvpn-linux-gui-1.4.1/lib/python3.9/site-packages/protonvpn_gui/view/server_list_components/non_secure_core_server_list_view.py", line 2, in <module>
    from .country_row import CountryRow
  File "/nix/store/7cyvp13f9xkkk2jg0bmqpv2g4v6ygh4d-protonvpn-linux-gui-1.4.1/lib/python3.9/site-packages/protonvpn_gui/view/server_list_components/country_row.py", line 7, in <module>
    from .revealer import ServerListRevealer
  File "/nix/store/7cyvp13f9xkkk2jg0bmqpv2g4v6ygh4d-protonvpn-linux-gui-1.4.1/lib/python3.9/site-packages/protonvpn_gui/view/server_list_components/revealer.py", line 2, in <module>
    from .server_row import ServerRow
  File "/nix/store/7cyvp13f9xkkk2jg0bmqpv2g4v6ygh4d-protonvpn-linux-gui-1.4.1/lib/python3.9/site-packages/protonvpn_gui/view/server_list_components/server_row.py", line 7, in <module>
    from .server_load import ServerLoad
  File "/nix/store/7cyvp13f9xkkk2jg0bmqpv2g4v6ygh4d-protonvpn-linux-gui-1.4.1/lib/python3.9/site-packages/protonvpn_gui/view/server_list_components/server_load.py", line 4, in <module>
    import cairo
  File "/nix/store/fk8z8br2yqim07lpjckjc5k0gz1sab2z-python3.10-pycairo-1.20.1/lib/python3.10/site-packages/cairo/__init__.py", line 1, in <module>
    from ._cairo import *  # noqa: F401,F403
ModuleNotFoundError: No module named 'cairo._cairo'
```
Please consider merging #155891. Thanks

From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.protonvpn-nm-lib: 3.7.0 -> 3.8.0
Date: Thu, 17 Mar 2022 12:55:47 +0000
Message-ID: <164518.r913095475@nixpkgs.nixlore.dev>
In-Reply-To: <164518@nixpkgs.nixlore.dev>
References: <164518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164518#pullrequestreview-913095475
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Found this issue on ProtonVPN when building on nixpkgs-review:
```
[nix-shell:~/.cache/nixpkgs-review/pr-164518]$ ./results/protonvpn-gui/bin/protonvpn
Traceback (most recent call last):
  File "/nix/store/rq43vys13p9vysxi6gcmnfn4xsvwll1q-protonvpn-linux-gui-1.7.0/bin/..protonvpn-wrapped-wrapped", line 6, in <module>
    from protonvpn_gui.main import main
  File "/nix/store/rq43vys13p9vysxi6gcmnfn4xsvwll1q-protonvpn-linux-gui-1.7.0/lib/python3.9/site-packages/protonvpn_gui/main.py", line 23, in <module>
    from .view.dashboard import DashboardView
  File "/nix/store/rq43vys13p9vysxi6gcmnfn4xsvwll1q-protonvpn-linux-gui-1.7.0/lib/python3.9/site-packages/protonvpn_gui/view/dashboard.py", line 32, in <module>
    from .server_list import ServerListView
  File "/nix/store/rq43vys13p9vysxi6gcmnfn4xsvwll1q-protonvpn-linux-gui-1.7.0/lib/python3.9/site-packages/protonvpn_gui/view/server_list.py", line 4, in <module>
    from .server_list_components.non_secure_core_server_list_view import NoneSecureCoreListView
  File "/nix/store/rq43vys13p9vysxi6gcmnfn4xsvwll1q-protonvpn-linux-gui-1.7.0/lib/python3.9/site-packages/protonvpn_gui/view/server_list_components/non_secure_core_server_list_view.py", line 2, in <module>
    from .country_row import CountryRow
  File "/nix/store/rq43vys13p9vysxi6gcmnfn4xsvwll1q-protonvpn-linux-gui-1.7.0/lib/python3.9/site-packages/protonvpn_gui/view/server_list_components/country_row.py", line 7, in <module>
    from .revealer import ServerListRevealer
  File "/nix/store/rq43vys13p9vysxi6gcmnfn4xsvwll1q-protonvpn-linux-gui-1.7.0/lib/python3.9/site-packages/protonvpn_gui/view/server_list_components/revealer.py", line 2, in <module>
    from .server_row import ServerRow
  File "/nix/store/rq43vys13p9vysxi6gcmnfn4xsvwll1q-protonvpn-linux-gui-1.7.0/lib/python3.9/site-packages/protonvpn_gui/view/server_list_components/server_row.py", line 7, in <module>
    from .server_load import ServerLoad
  File "/nix/store/rq43vys13p9vysxi6gcmnfn4xsvwll1q-protonvpn-linux-gui-1.7.0/lib/python3.9/site-packages/protonvpn_gui/view/server_list_components/server_load.py", line 4, in <module>
    import cairo
  File "/nix/store/frscimplwg6b4dfplh2gnlrhadg1pd83-python3.10-pycairo-1.20.1/lib/python3.10/site-packages/cairo/__init__.py", line 1, in <module>
    from ._cairo import *  # noqa: F401,F403
ModuleNotFoundError: No module named 'cairo._cairo'
```
But building it normally works.

Reviewed-by: WolfangAukang <WolfangAukang@users.noreply.github.com>

From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.gaphas: 3.1.9 -> 3.5.0
Date: Thu, 20 Jan 2022 15:15:31 +0000
Message-ID: <155718.c1017611103@nixpkgs.nixlore.dev>
In-Reply-To: <155718@nixpkgs.nixlore.dev>
References: <155718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155718#issuecomment-1017611103
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build crashes main dependency gaphor:
```
[nix-shell:~/.cache/nixpkgs-review/pr-155718]$ ./results/gaphor/bin/gaphor
Traceback (most recent call last):
  File "/nix/store/zfs86wbh9d43x1zsyvq6c5ghzyv33vgv-gaphor-2.6.5/lib/python3.9/site-packages/gaphor/ui/__init__.py", line 121, in app_activate
    application.new_session()
  File "/nix/store/zfs86wbh9d43x1zsyvq6c5ghzyv33vgv-gaphor-2.6.5/lib/python3.9/site-packages/gaphor/application.py", line 85, in new_session
    return self._new_session(services=services)
  File "/nix/store/zfs86wbh9d43x1zsyvq6c5ghzyv33vgv-gaphor-2.6.5/lib/python3.9/site-packages/gaphor/application.py", line 102, in _new_session
    session = Session(services=services)
  File "/nix/store/zfs86wbh9d43x1zsyvq6c5ghzyv33vgv-gaphor-2.6.5/lib/python3.9/site-packages/gaphor/application.py", line 188, in __init__
    services_by_name: dict[str, Service] = initialize("gaphor.services", services)
  File "/nix/store/zfs86wbh9d43x1zsyvq6c5ghzyv33vgv-gaphor-2.6.5/lib/python3.9/site-packages/gaphor/entrypoint.py", line 13, in initialize
    return init_entry_points(load_entry_points(scope, services), **known_services)
  File "/nix/store/zfs86wbh9d43x1zsyvq6c5ghzyv33vgv-gaphor-2.6.5/lib/python3.9/site-packages/gaphor/entrypoint.py", line 25, in load_entry_points
    cls = ep.load()
  File "/nix/store/dn4fwp0yx6nsa85cr20cwvdmg64xwmcy-python3-3.9.9/lib/python3.9/importlib/metadata.py", line 77, in load
    module = import_module(match.group('module'))
  File "/nix/store/dn4fwp0yx6nsa85cr20cwvdmg64xwmcy-python3-3.9.9/lib/python3.9/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1030, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1007, in _find_and_load
  File "<frozen importlib._bootstrap>", line 986, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 680, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 850, in exec_module
  File "<frozen importlib._bootstrap>", line 228, in _call_with_frames_removed
  File "/nix/store/zfs86wbh9d43x1zsyvq6c5ghzyv33vgv-gaphor-2.6.5/lib/python3.9/site-packages/gaphor/plugins/console/consolewindow.py", line 12, in <module>
    from gaphor.services.properties import get_config_dir
  File "/nix/store/zfs86wbh9d43x1zsyvq6c5ghzyv33vgv-gaphor-2.6.5/lib/python3.9/site-packages/gaphor/services/properties.py", line 17, in <module>
    from gaphor.core.modeling.event import ModelFlushed
  File "/nix/store/zfs86wbh9d43x1zsyvq6c5ghzyv33vgv-gaphor-2.6.5/lib/python3.9/site-packages/gaphor/core/modeling/__init__.py", line 1, in <module>
    from gaphor.core.modeling.coremodel import Comment
  File "/nix/store/zfs86wbh9d43x1zsyvq6c5ghzyv33vgv-gaphor-2.6.5/lib/python3.9/site-packages/gaphor/core/modeling/coremodel.py", line 8, in <module>
    from gaphor.core.modeling.diagram import Diagram
  File "/nix/store/zfs86wbh9d43x1zsyvq6c5ghzyv33vgv-gaphor-2.6.5/lib/python3.9/site-packages/gaphor/core/modeling/diagram.py", line 22, in <module>
    import gaphas
  File "/nix/store/vkd50z0y3s6m8zs1cqy3lwhq6hwv3w8p-python3.10-gaphas-3.5.0/lib/python3.10/site-packages/gaphas/__init__.py", line 38, in <module>
    from gaphas.canvas import Canvas
  File "/nix/store/vkd50z0y3s6m8zs1cqy3lwhq6hwv3w8p-python3.10-gaphas-3.5.0/lib/python3.10/site-packages/gaphas/canvas.py", line 33, in <module>
    import cairo
  File "/nix/store/fk8z8br2yqim07lpjckjc5k0gz1sab2z-python3.10-pycairo-1.20.1/lib/python3.10/site-packages/cairo/__init__.py", line 1, in <module>
    from ._cairo import *  # noqa: F401,F403
ModuleNotFoundError: No module named 'cairo._cairo'
```
I would recommend merging #148828 first, then updating this library later.

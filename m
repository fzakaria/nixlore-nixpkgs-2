From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.gaphas: 3.5.0 -> 3.5.1
Date: Sat, 12 Mar 2022 15:23:59 +0000
Message-ID: <163839.c1065901650@nixpkgs.nixlore.dev>
In-Reply-To: <163839@nixpkgs.nixlore.dev>
References: <163839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163839#issuecomment-1065901650
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update breaks `gaphor`. It builds successfully, but when creating a new diagram, I get this error:
```
Traceback (most recent call last):
  File "/nix/store/3w7sg3g96jgv5pzflb2ymr6pxvqqjz3w-gaphor-2.8.2/lib/python3.9/site-packages/gaphor/ui/greeter.py", line 179, in _on_template_activated
    session = self.application.new_session(template=translated_model)
  File "/nix/store/3w7sg3g96jgv5pzflb2ymr6pxvqqjz3w-gaphor-2.8.2/lib/python3.9/site-packages/gaphor/application.py", line 93, in new_session
    return self._new_session(
  File "/nix/store/3w7sg3g96jgv5pzflb2ymr6pxvqqjz3w-gaphor-2.8.2/lib/python3.9/site-packages/gaphor/application.py", line 99, in _new_session
    session = Session(services=services)
  File "/nix/store/3w7sg3g96jgv5pzflb2ymr6pxvqqjz3w-gaphor-2.8.2/lib/python3.9/site-packages/gaphor/application.py", line 185, in __init__
    services_by_name: dict[str, Service] = initialize("gaphor.services", services)
  File "/nix/store/3w7sg3g96jgv5pzflb2ymr6pxvqqjz3w-gaphor-2.8.2/lib/python3.9/site-packages/gaphor/entrypoint.py", line 13, in initialize
    return init_entry_points(load_entry_points(scope, services), **known_services)
  File "/nix/store/3w7sg3g96jgv5pzflb2ymr6pxvqqjz3w-gaphor-2.8.2/lib/python3.9/site-packages/gaphor/entrypoint.py", line 29, in load_entry_points
    cls = ep.load()
  File "/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/lib/python3.9/importlib/metadata.py", line 77, in load
    module = import_module(match.group('module'))
  File "/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/lib/python3.9/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1030, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1007, in _find_and_load
  File "<frozen importlib._bootstrap>", line 986, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 680, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 850, in exec_module
  File "<frozen importlib._bootstrap>", line 228, in _call_with_frames_removed
  File "/nix/store/3w7sg3g96jgv5pzflb2ymr6pxvqqjz3w-gaphor-2.8.2/lib/python3.9/site-packages/gaphor/plugins/console/consolewindow.py", line 12, in <module>
    from gaphor.services.properties import get_config_dir
  File "/nix/store/3w7sg3g96jgv5pzflb2ymr6pxvqqjz3w-gaphor-2.8.2/lib/python3.9/site-packages/gaphor/services/properties.py", line 17, in <module>
    from gaphor.core.modeling.event import ModelFlushed
  File "/nix/store/3w7sg3g96jgv5pzflb2ymr6pxvqqjz3w-gaphor-2.8.2/lib/python3.9/site-packages/gaphor/core/modeling/__init__.py", line 1, in <module>
    from gaphor.core.modeling.coremodel import Comment
  File "/nix/store/3w7sg3g96jgv5pzflb2ymr6pxvqqjz3w-gaphor-2.8.2/lib/python3.9/site-packages/gaphor/core/modeling/coremodel.py", line 24, in <module>
    from gaphor.core.modeling.diagram import Diagram
  File "/nix/store/3w7sg3g96jgv5pzflb2ymr6pxvqqjz3w-gaphor-2.8.2/lib/python3.9/site-packages/gaphor/core/modeling/diagram.py", line 22, in <module>
    import gaphas
  File "/nix/store/jpajy0c10zmryw3d8m0va9rvicmj5lhy-python3.10-gaphas-3.5.1/lib/python3.10/site-packages/gaphas/__init__.py", line 38, in <module>
    from gaphas.canvas import Canvas
  File "/nix/store/jpajy0c10zmryw3d8m0va9rvicmj5lhy-python3.10-gaphas-3.5.1/lib/python3.10/site-packages/gaphas/canvas.py", line 33, in <module>
    import cairo
  File "/nix/store/3qf7r0lcqglrlnqychaq75gkmham0hcg-python3.10-pycairo-1.20.1/lib/python3.10/site-packages/cairo/__init__.py", line 1, in <module>
    from ._cairo import *  # noqa: F401,F403
ModuleNotFoundError: No module named 'cairo._cairo'
```
Looks related to https://github.com/pygobject/pycairo/issues/192, but there are no responses.

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] home-assistant: 2021.1.5 -> 2021.2.0
Date: Wed, 03 Feb 2021 20:02:08 +0000
Message-ID: <111785.c772784234@nixpkgs.nixlore.dev>
In-Reply-To: <111785@nixpkgs.nixlore.dev>
References: <111785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111785#issuecomment-772784234
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing config requires `python-openzwave-mqtt`, which in turn requires `asyncio_mqtt`.
```
____________ ERROR collecting tests/components/config/test_zwave.py ____________
ImportError while importing test module '/build/source/tests/components/config/test_zwave.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/wkw6fsjasr7jbbrlakxxpbiapa8hws42-python3-3.8.7/lib/python3.8/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/components/config/test_zwave.py:9: in <module>
    from homeassistant.components.zwave import DATA_NETWORK, const
homeassistant/components/zwave/__init__.py:40: in <module>
    from . import const, websocket_api as wsapi, workaround
homeassistant/components/zwave/websocket_api.py:5: in <module>
    from homeassistant.components.ozw.const import DOMAIN as OZW_DOMAIN
homeassistant/components/ozw/__init__.py:6: in <module>
    from openzwavemqtt import OZWManager, OZWOptions
E   ModuleNotFoundError: No module named 'openzwavemqtt'
```

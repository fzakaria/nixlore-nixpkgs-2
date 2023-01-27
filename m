From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.fastapi: 0.88.0 -> 0.92.0
Date: Fri, 27 Jan 2023 23:18:39 +0000
Message-ID: <213025.c1407183927@nixpkgs.nixlore.dev>
In-Reply-To: <213025@nixpkgs.nixlore.dev>
References: <213025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213025#issuecomment-1407183927
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks spotdl:
````
Executing pytestCheckPhase
ImportError while loading conftest '/build/source/tests/conftest.py'.
tests/conftest.py:7: in <module>
    from spotdl.download.downloader import Downloader
spotdl/__init__.py:14: in <module>
    from spotdl.console import console_entry_point
spotdl/console/__init__.py:5: in <module>
    from spotdl.console.entry_point import console_entry_point
spotdl/console/entry_point.py:19: in <module>
    from spotdl.console.web import web
spotdl/console/web.py:20: in <module>
    from spotdl.utils.web import (
spotdl/utils/web.py:215: in <module>
    def song_from_url(url: str) -> Song:
/nix/store/wgjf5l0xlgmapydflxydg1318dvc9d13-python3.10-fastapi-0.89.1/lib/python3.10/site-packages/fastapi/routing.py:638: in decorator
    self.add_api_route(
/nix/store/wgjf5l0xlgmapydflxydg1318dvc9d13-python3.10-fastapi-0.89.1/lib/python3.10/site-packages/fastapi/routing.py:577: in add_api_route
    route = route_class(
/nix/store/wgjf5l0xlgmapydflxydg1318dvc9d13-python3.10-fastapi-0.89.1/lib/python3.10/site-packages/fastapi/routing.py:405: in __init__
    self.response_field = create_response_field(
/nix/store/wgjf5l0xlgmapydflxydg1318dvc9d13-python3.10-fastapi-0.89.1/lib/python3.10/site-packages/fastapi/utils.py:90: in create_response_field
    raise fastapi.exceptions.FastAPIError(
E   fastapi.exceptions.FastAPIError: Invalid args for response field! Hint: check that <class 'spotdl.types.song.Song'> is a valid Pydantic field type. If you are using a return type annotation that is not a valid Pydantic field (e.g. Union[Response, dict, None]) you can disable generating the response model from the type annotation with the path operation decorator parameter response_model=None. Read more: https://fastapi.tiangolo.com/tutorial/response-model/
````

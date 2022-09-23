From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.aiofile: init at 3.8.0
Date: Fri, 23 Sep 2022 08:05:03 +0000
Message-ID: <192505.c1255910541@nixpkgs.nixlore.dev>
In-Reply-To: <192505@nixpkgs.nixlore.dev>
References: <192505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192505#issuecomment-1255910541
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is a timing issue and might occur only on my system?
```
__________________ test_async_open_line_iter[default-sizes3] ___________________

sizes = [100, 500]
async_open = functools.partial(<function async_open at 0x7ffff5da15a0>, context=None)
tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/test_async_open_line_iter_defa3')

    @pytest.mark.parametrize("sizes", [[1, 2], [2, 10], [10, 20], [100, 500]])
    async def test_async_open_line_iter(sizes, async_open, tmp_path: Path):
>       async with async_open(tmp_path / "file.txt", "w+") as afp:

tests/test_aio.py:548: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
aiofile/utils.py:334: in async_open
    afp = AIOFile(str(file_specifier), mode, *args, **kwargs)
aiofile/aio.py:130: in __init__
    self.__context = context or get_default_context()
aiofile/aio.py:326: in get_default_context
    return create_context()
aiofile/aio.py:308: in create_context
    context = caio.AsyncioContext(max_requests, loop=loop)
/nix/store/yym7rv280vbcaap5h1d28zbvw9jyq3n7-python3.10-caio-0.9.8/lib/python3.10/site-packages/caio/asyncio_base.py:22: in __init__
    self.context = self._create_context(max_requests, **kwargs)
/nix/store/yym7rv280vbcaap5h1d28zbvw9jyq3n7-python3.10-caio-0.9.8/lib/python3.10/site-packages/caio/linux_aio_asyncio.py:10: in _create_context
    context = super()._create_context(max_requests)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <caio.linux_aio_asyncio.AsyncioContext object at 0x7fffe7f5d510>
max_requests = 512, kwargs = {}

    def _create_context(self, max_requests, **kwargs):
>       return self.CONTEXT_CLASS(max_requests=max_requests, **kwargs)
E       SystemError: (11, 'Resource temporarily unavailable')

/nix/store/yym7rv280vbcaap5h1d28zbvw9jyq3n7-python3.10-caio-0.9.8/lib/python3.10/site-packages/caio/asyncio_base.py:25: SystemError
```

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.phonemizer: fix build
Date: Tue, 10 May 2022 04:19:35 +0000
Message-ID: <172274.c1121900192@nixpkgs.nixlore.dev>
In-Reply-To: <172274@nixpkgs.nixlore.dev>
References: <172274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172274#issuecomment-1121900192
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
_____________________________ test_dlinfo_path[c] ______________________________
lib_name = 'c'
    @pytest.mark.parametrize('lib_name', [
        'c',
        'dl',
        'python_grasp',
    ])
    def test_dlinfo_path(lib_name):
        lib_filename = ctypes.util.find_library(lib_name)
        if not lib_filename:
            pytest.xfail('lib{} not found'.format(lib_name))
        lib = ctypes.cdll.LoadLibrary(lib_filename)
        dlinfo = DLInfo(lib)
>       assert os.path.exists(dlinfo.path)
E       AssertionError: assert False
E        +  where False = <function exists at 0x10ff26cb0>('/usr/lib/libc.dylib')
E        +    where <function exists at 0x10ff26cb0> = <module 'posixpath' from '/nix/store/yd6kyg0ml79qamkhiqk1mrf3lvhcv0mb-python3-3.10.4/lib/python3.10/posixpath.py'>.exists
E        +      where <module 'posixpath' from '/nix/store/yd6kyg0ml79qamkhiqk1mrf3lvhcv0mb-python3-3.10.4/lib/python3.10/posixpath.py'> = os.path
E        +    and   '/usr/lib/libc.dylib' = <dlinfo._macosx.DLInfo object at 0x111162080>.path
```
@NixOS/darwin-maintainers Any idea what's going on? Here's the relevant upstream code: https://github.com/cloudflightio/python-dlinfo/blob/master/dlinfo/_macosx.py

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wavefile: init at 1.5
Date: Thu, 11 Nov 2021 05:12:11 +0000
Message-ID: <145156.rc747206614@nixpkgs.nixlore.dev>
In-Reply-To: <145156.patch.5fd4c742d89b@nixpkgs.nixlore.dev>
References: <145156@nixpkgs.nixlore.dev> <145156.patch.5fd4c742d89b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145156#discussion_r747206614
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wavefile/default.nix b/pkgs/development/python-modules/wavefile/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    pyaudio
> +    numpy
> +    libsndfile
> +  ];
> +
> +  # Fix check error
> +  # OSError: libsndfile.so.1: cannot open shared object file: No such file or directory
> +  LD_LIBRARY_PATH = lib.makeLibraryPath [ libsndfile ];

This is the problem, in `$out//lib/python3.9/site-packages/wavefile/libsndfile.py`:

```
_lib=None
try:
    from ctypes.util import find_library
    #does the user already have libsamplerate installed?
    if sys.platform == 'win32' :
        dllPath = find_library(dllName)
    else :
        dllPath = dllName
    _lib = ct.CDLL(dllPath)
except:
    try:
        #if not, get the dll installed with the wrapper
        import os
        dllPath = os.path.dirname(os.path.abspath(__file__))
        _lib = ct.CDLL(os.path.join(dllPath, dllName))
    except:
        raise Exception("could not import libsndfile dll, make sure the dll '%s' is in the path"%(dllName))
```

this should be replaced with:

```
_lib = ct.CDLL("${lib.getLib libsndfile}/lib/libsndfile.${stdenv.hostPlatform.extensions.sharedLibrary}")

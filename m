From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wavefile: init at 1.5
Date: Tue, 09 Nov 2021 22:02:23 +0000
Message-ID: <145156.rc746080876@nixpkgs.nixlore.dev>
In-Reply-To: <145156.rc745269659@nixpkgs.nixlore.dev>
References: <145156@nixpkgs.nixlore.dev> <145156.rc745269659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145156#discussion_r746080876
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wavefile/default.nix b/pkgs/development/python-modules/wavefile/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  checkInputs = [
> +    pytestCheckHook
> +    pyaudio
> +    numpy
> +    libsndfile
> +  ];
> +
> +  LD_LIBRARY_PATH = lib.makeLibraryPath [ pkgs.libsndfile ];

@jonringer when doCheck = true; not having that generates the first errors
```
==================================== ERRORS ====================================
____________________ ERROR collecting test/wavefileTest.py _____________________
wavefile/libsndfile.py:38: in <module>
    _lib = ct.CDLL(dllPath)
/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/lib/python3.9/ctypes/__init__.py:374: in __init__
    self._handle = _dlopen(self._name, mode)
E   OSError: libsndfile.so.1: cannot open shared object file: No such file or directory

During handling of the above exception, another exception occurred:
wavefile/libsndfile.py:44: in <module>
    _lib = ct.CDLL(os.path.join(dllPath, dllName))
/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/lib/python3.9/ctypes/__init__.py:374: in __init__
    self._handle = _dlopen(self._name, mode)
E   OSError: /build/source/wavefile/libsndfile.so.1: cannot open shared object file: No such file or directory
```

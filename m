From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] pythonPackages.google*: Cleanups, updates, fix dependencies
Date: Wed, 06 Jan 2021 22:22:41 +0000
Message-ID: <108536.rc552994210@nixpkgs.nixlore.dev>
In-Reply-To: <108536.patch.ac391fdc0bad@nixpkgs.nixlore.dev>
References: <108536@nixpkgs.nixlore.dev> <108536.patch.ac391fdc0bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108536#discussion_r552994210
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-crc32c/default.nix b/pkgs/development/python-modules/google-crc32c/default.nix
> @@ -1,31 +1,31 @@
> [...]
>  
>    LDFLAGS = "-L${crc32c}/lib";
>    CFLAGS = "-I${crc32c}/include";
>  
>    checkInputs = [ pytestCheckHook crc32c ];
> -  pythonImportsCheck = [ "google_crc32c" ];
> +
> +  pythonImportsCheck = [ "google-crc32c" ];

```suggestion
  pythonImportsCheck = [ "google_crc32c" ];
```
```
builder for '/nix/store/ds2pcc7kykwfz92mza17942vcbizwfqr-python3.9-google-crc32c-1.1.0.drv' failed with exit code 1; last 10 log lines:
  Check whether the following modules can be imported: google-crc32c
  Traceback (most recent call last):
    File "<string>", line 1, in <module>
    File "<string>", line 1, in <lambda>
    File "/nix/store/r5dcj0y1s34sr5vjdlvff1vgnbnvnfrp-python3-3.9.1/lib/python3.9/importlib/__init__.py", line 127, in import_module
      return _bootstrap._gcd_import(name[level:], package, level)
    File "<frozen importlib._bootstrap>", line 1030, in _gcd_import
    File "<frozen importlib._bootstrap>", line 1007, in _find_and_load
    File "<frozen importlib._bootstrap>", line 984, in _find_and_load_unlocked
  ModuleNotFoundError: No module named 'google-crc32c'
```

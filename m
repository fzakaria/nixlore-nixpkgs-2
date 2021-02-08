From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's ctypes broken on macOS Big Sur
Date: Mon, 08 Feb 2021 14:54:57 +0000
Message-ID: <105038.c775205761@nixpkgs.nixlore.dev>
In-Reply-To: <105038@nixpkgs.nixlore.dev>
References: <105038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105038#issuecomment-775205761
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has this actually been resolved in any new release?
I think 3.8.7 as well as 3.9.1 are currently both failing the find_library call for me on Big Sur (fine on Catalina)

```
# sw_vers
ProductName:	macOS
ProductVersion:	11.2
BuildVersion:	20D64
```

3.8.7:
```
nix/store/zlck50w2v1ypwk9yqkfy8mf4kmcs89c9-python3-3.8.7/bin/python3.8
Python 3.8.7 (default, Feb  5 2021, 19:55:34) 
[Clang 7.1.0 (tags/RELEASE_710/final)] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> from ctypes.util import find_library; find_library("c")
>>> 
```

And 3.9:
```
nix/store/fk1lwfjvpzzh7d1sj8jyi832kzqczsmi-python3-3.9.1/bin/python3.9
Python 3.9.1 (default, Feb  5 2021, 19:44:28) 
[Clang 7.1.0 (tags/RELEASE_710/final)] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> from ctypes.util import find_library; find_library("c")
>>> 
```

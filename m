From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's ctypes broken on macOS Big Sur
Date: Mon, 19 Jul 2021 01:20:02 +0000
Message-ID: <105038.c882156341@nixpkgs.nixlore.dev>
In-Reply-To: <105038@nixpkgs.nixlore.dev>
References: <105038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105038#issuecomment-882156341
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### It seems like the following define-flag needs to be set when compiling python/cpython:
- `HAVE_DYLD_SHARED_CACHE_CONTAINS_PATH`

As you can see here, the function `_dyld_shared_cache_contains_path` won't exist unless `HAVE_DYLD_SHARED_CACHE_CONTAINS_PATH` has been defined:
https://github.com/python/cpython/blob/2c2055884420f22afb4d2045bbdab7aa1394cb63/Modules/_ctypes/callproc.c#L1995-L1997

Since /usr/bin/python3 (Python 3.8.2) seems to have been compiled with this flag on both Catalina and Big Sur, it probably wouldn't hurt to enable this in general for the versions of Python from nixpkgs.

It seems the pull request to cpython introducing `_dyld_shared_cache_contains_path` (https://github.com/python/cpython/pull/22855/files) is currently only used in nixpkgs.python39. Probably shouldn't be too hard to also get this into nixpkgs.python38.

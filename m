From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.uvicorn 0.11.5 -> 0.12.2 and fix tests on darwin
Date: Wed, 18 Nov 2020 00:10:34 +0000
Message-ID: <104006.c729290485@nixpkgs.nixlore.dev>
In-Reply-To: <104006@nixpkgs.nixlore.dev>
References: <104006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104006#issuecomment-729290485
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built for Python 3.8, but not Python 3.7. Should it build for Python 3.7 and if not then add `isPy37` along with `isPy27`?
```
$ nix-build . -A python37Packages.uvicorn
these derivations will be built:                                                                                                                             
  /nix/store/dsqapcd4nzxkasn4pw9psdqrhrlr10yl-python3.7-uvicorn-0.12.2.drv
...
ERROR: Could not find a version that satisfies the requirement typing-extensions; python_version < "3.8" (from uvicorn==0.12.2) (from versions: none)
ERROR: No matching distribution found for typing-extensions; python_version < "3.8" (from uvicorn==0.12.2)
builder for '/nix/store/dsqapcd4nzxkasn4pw9psdqrhrlr10yl-python3.7-uvicorn-0.12.2.drv' failed with exit code 1
error: build of '/nix/store/dsqapcd4nzxkasn4pw9psdqrhrlr10yl-python3.7-uvicorn-0.12.2.drv' failed
```

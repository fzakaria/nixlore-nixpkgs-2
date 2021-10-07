From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.python3 has no builtin modules
Date: Thu, 07 Oct 2021 07:46:11 +0000
Message-ID: <138448.c937539452@nixpkgs.nixlore.dev>
In-Reply-To: <138448@nixpkgs.nixlore.dev>
References: <138448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138448#issuecomment-937539452
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it's possible to build these statically into cpython itself, by putting '*static*' at the top of Modules/Setup and uncommenting any needed modules.

However, there's still the issue of other loadable modules, which need to be dynamic libs for cpython to be able to load them, so pkgsStatic can have problems building them, e.g. python3.pkgs.libxml2. And trying to load these modules seems to fail because we are using musl's nonfunctional stub dlopen:
```
$ nix-shell -p pkgsStatic.python3 -p python3.pkgs.libxml2 --run 'python3 -c "import libxml2"'                                                                 
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/s65dqlhjji7x6m4girn1ifzg4z1jcgys-libxml2-2.9.12-py/lib/python3.9/site-packages/libxml2.py", line 1, in <module>
    import libxml2mod
ImportError: Dynamic loading not supported
```
So I still don't have a good solution here, ideally we'd be able to build a static cpython which can still dlopen loadable modules.

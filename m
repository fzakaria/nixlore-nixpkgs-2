From: "B4rc1" <B4rc1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 5.12.1 -> 5.15.0
Date: Thu, 20 Oct 2022 18:33:05 +0000
Message-ID: <196410.c1285976543@nixpkgs.nixlore.dev>
In-Reply-To: <196410@nixpkgs.nixlore.dev>
References: <196410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196410#issuecomment-1285976543
X-GitHub-Login: B4rc1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If i just move `gobject-introspection` into native build inputs I get:
```
Traceback (most recent call last):
  File "/nix/store/nc2ig7brdhg01pmbp4rfqd6is908yll4-python3.9-pygobject-3.42.1/lib/python3.9/site-packages/gi/importer.py", line 142, in load_module
    introspection_module = get_introspection_module(namespace)
  File "/nix/store/nc2ig7brdhg01pmbp4rfqd6is908yll4-python3.9-pygobject-3.42.1/lib/python3.9/site-packages/gi/module.py", line 257, in get_introspection_module
    module = IntrospectionModule(namespace, version)
  File "/nix/store/nc2ig7brdhg01pmbp4rfqd6is908yll4-python3.9-pygobject-3.42.1/lib/python3.9/site-packages/gi/module.py", line 109, in __init__
    repository.require(namespace, version)
gi.RepositoryError: Typelib file for namespace 'Pango', version '1.0' not found

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/wqc74ydd00893zdrfrzrf0xqincc8q4r-ulauncher-5.15.0/bin/.ulauncher-wrapped", line 28, in <module>
    from ulauncher.main import main
  File "/nix/store/wqc74ydd00893zdrfrzrf0xqincc8q4r-ulauncher-5.15.0/lib/python3.9/site-packages/ulauncher/main.py", line 18, in <module>
    from gi.repository import Gtk, GLib
  File "/nix/store/nc2ig7brdhg01pmbp4rfqd6is908yll4-python3.9-pygobject-3.42.1/lib/python3.9/site-packages/gi/importer.py", line 144, in load_module
    raise ImportError(e)
ImportError: Typelib file for namespace 'Pango', version '1.0' not found
```
Indicating that pango is missing, which makes sense since it is not in the `nativeBuildInputs`...

Maybe this an issue with how I test the package, as I have my own package overlay where I define this derivation. Although this should not matter, as to my knowledge nix is sandboxed so no matter how you build a package, if it has the same inputs and same derivation it produces the same Package.

EDIT: Okay it is indeed a problem with how I test it... really wired but today I learned to always test on nixpkgs not on an overlay...

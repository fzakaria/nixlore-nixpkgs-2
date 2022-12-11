From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.cython: run tests
Date: Sun, 11 Dec 2022 16:38:26 +0000
Message-ID: <205350.c1345600207@nixpkgs.nixlore.dev>
In-Reply-To: <205350@nixpkgs.nixlore.dev>
References: <205350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205350#issuecomment-1345600207
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confusing.

Adding debugging statements:
```
   checkPhase = ''
+    sed -i '1120i\            import inspect' runtests.py
+    sed -i '1121i\            print(type(build_extension).__mro__)' runtests.py
+    sed -i '1122i\            print(isinstance(build_extension.extensions[0], inspect.getmodule(type(build_extension).__mro__[1]).Extension))' runtests.py
+    sed -i '1123i\            print(inspect.getmodule(type(build_extension).__mro__[1]).Extension)' runtests.py
+    sed -i '1124i\            print(build_extension.extensions)' runtests.py
     export HOME="$NIX_BUILD_TOP"
```
results in e.g.
```
(<class '__main__.build_ext'>, <class 'distutils.command.build_ext.build_ext'>, <class 'distutils.cmd.Command'>, <class 'object'>)
True
<class 'setuptools.extension.Extension'>
[<setuptools.extension.Extension('a_capi') at 0x7fde1744f0>]
```
Suggesting:
 - The extension passed in `build_extension.extensions` is a `setuptools.extension.Extension`
 - The `Extension` that `build_ext.check_extensions_list()` is type-comparing it with is also `setuptools.extension.Extension`
 - If we do the "same" `isinstance` check outside `distutils` it seems to pass ok.

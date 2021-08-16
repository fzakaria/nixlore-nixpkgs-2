From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libyamlcpp: 0.6.3 -> 0.7.0
Date: Mon, 16 Aug 2021 13:12:21 +0000
Message-ID: <133921.c899498827@nixpkgs.nixlore.dev>
In-Reply-To: <133921@nixpkgs.nixlore.dev>
References: <133921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133921#issuecomment-899498827
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello and sorry for the bother,
> It seems conky wont build anymore
>
> This is my output inside a nix-shell
>
> ```shell
> 14:08 $ nix-shell -p conky
> these 2 derivations will be built:
>   /nix/store/ph8qri4wddqmk3bg3khgkc1zsf6rqx23-toluapp-1.0.93.drv
>   /nix/store/hmsc40v3q9v4n9838l3yd07hj0gf65pa-conky-1.12.2.drv
> building '/nix/store/ph8qri4wddqmk3bg3khgkc1zsf6rqx23-toluapp-1.0.93.drv'...
> unpacking sources
> unpacking source archive /nix/store/vlmqdmw9mbaa1cxwlixk1w8ffbxabfb6-source
> source root is source
> patching sources
> applying patch /nix/store/7zyw4c46rf587s5gyp7klwgfdz04j3gm-environ-and-linux-is-kinda-posix.patch
> patching file SConstruct
> patching file config_posix.py
> applying patch /nix/store/vdljzg1nl0781basvmp11wbx7a4ca9p2-headers.patch
> patching file include/tolua++.h
> configuring
> no configure script, doing nothing
> building
> build flags: prefix=/nix/store/w0c2pxw56dsdkgnjkmr7br6ghvm4h7i6-toluapp-1.0.93
> scons: Reading SConscript files ...
> 
> scons: warning: The Options class is deprecated; use the Variables class instead.
> File "/build/source/SConstruct", line 17, in <module>
> ********* tolua is  bin/tolua++_bootstrap
> AttributeError: '_io.TextIOWrapper' object has no attribute 'xreadlines':
>   File "/build/source/SConstruct", line 158:
>     SConscript('src/bin/SCsub')
>   File "/nix/store/fhkzxcb3lysn4m3n08xhf5r8frymckg7-scons-3.0.1/lib/python3.9/site-packages/scons-3.0.1/SCons/Script/SConscript.py", line 614:
>     return method(*args, **kw)
>   File "/nix/store/fhkzxcb3lysn4m3n08xhf5r8frymckg7-scons-3.0.1/lib/python3.9/site-packages/scons-3.0.1/SCons/Script/SConscript.py", line 551:
>     return _SConscript(self.fs, *files, **subst_kw)
>   File "/nix/store/fhkzxcb3lysn4m3n08xhf5r8frymckg7-scons-3.0.1/lib/python3.9/site-packages/scons-3.0.1/SCons/Script/SConscript.py", line 255:
>     exec(compile(_file_.read(), _file_.name, 'exec'),
>   File "/build/source/src/bin/SCsub", line 8:
>     toluabind = env.LuaBinding('toluabind.c', 'tolua_scons.pkg', 'tolua', bootstrap = True)
>   File "/build/source/SConstruct", line 113:
>     self.pkg_scan_dep(target, psource)
>   File "/build/source/SConstruct", line 66:
>     for linea in pkg.xreadlines():
> error: builder for '/nix/store/ph8qri4wddqmk3bg3khgkc1zsf6rqx23-toluapp-1.0.93.drv' failed with exit code 2;
>        last 10 log lines:
>        >   File "/nix/store/fhkzxcb3lysn4m3n08xhf5r8frymckg7-scons-3.0.1/lib/python3.9/site-packages/scons-3.0.1/SCons/Script/SConscript.py", line 551:
>        >     return _SConscript(self.fs, *files, **subst_kw)
>        >   File "/nix/store/fhkzxcb3lysn4m3n08xhf5r8frymckg7-scons-3.0.1/lib/python3.9/site-packages/scons-3.0.1/SCons/Script/SConscript.py", line 255:
>        >     exec(compile(_file_.read(), _file_.name, 'exec'),
>        >   File "/build/source/src/bin/SCsub", line 8:
>        >     toluabind = env.LuaBinding('toluabind.c', 'tolua_scons.pkg', 'tolua', bootstrap = True)
>        >   File "/build/source/SConstruct", line 113:
>        >     self.pkg_scan_dep(target, psource)
>        >   File "/build/source/SConstruct", line 66:
>        >     for linea in pkg.xreadlines():
>        For full logs, run 'nix log /nix/store/ph8qri4wddqmk3bg3khgkc1zsf6rqx23-toluapp-1.0.93.drv'.
> error: 1 dependencies of derivation '/nix/store/hmsc40v3q9v4n9838l3yd07hj0gf65pa-conky-1.12.2.drv' failed to build
> ```
Looks like it is using the wrong scons version or the wrong python version all along. It probably only worked by accident... *sigh* I'll give this a look in a bit.

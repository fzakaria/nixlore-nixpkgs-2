From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamlib: fix darwin
Date: Mon, 17 May 2021 21:53:17 +0000
Message-ID: <122996.c842667500@nixpkgs.nixlore.dev>
In-Reply-To: <122996@nixpkgs.nixlore.dev>
References: <122996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122996#issuecomment-842667500
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmmm, on macos 10.15, fails for me with:

```
make[2]: Entering directory '/private/tmp/nix-build-hamlib-3.3.drv-0/hamlib-3.3/bindings'
  CC       hamlibpy_wrap.lo
  CCLD     _Hamlib.la
  CC       hamlibtcl_wrap.lo
  CCLD     hamlibtcl.la
Undefined symbols for architecture x86_64:
  "_TclFreeObj", referenced from:
      _SWIG_Tcl_MethodCommand in hamlibtcl_wrap.o
      _SWIG_Tcl_ObjectDelete in hamlibtcl_wrap.o
      _SWIG_Tcl_ObjectConstructor in hamlibtcl_wrap.o
      __wrap_hamlib_version_get in hamlibtcl_wrap.o
      __wrap_hamlib_copyright_get in hamlibtcl_wrap.o
  "_Tcl_AppendElement", referenced from:
      _SWIG_Tcl_MethodCommand in hamlibtcl_wrap.o
  "_Tcl_AppendResult", referenced from:
      __wrap_new_Rig in hamlibtcl_wrap.o
      _SWIG_Tcl_GetArgs in hamlibtcl_wrap.o
      __wrap_Rig_open in hamlibtcl_wrap.o
      __wrap_Rig_close in hamlibtcl_wrap.o
      __wrap_Rig_set_freq in hamlibtcl_wrap.o
      __wrap_Rig_set_mode in hamlibtcl_wrap.o
      __wrap_Rig_set_ptt in hamlibtcl_wrap.o
...
...
...
  "_Tcl_SetVar2", referenced from:
      _Hamlib_Init in hamlibtcl_wrap.o
      __wrap_hamlib_version_get in hamlibtcl_wrap.o
      __wrap_hamlib_copyright_get in hamlibtcl_wrap.o
  "_Tcl_TraceVar2", referenced from:
      _Hamlib_Init in hamlibtcl_wrap.o
  "_Tcl_VarEval", referenced from:
      _SWIG_Tcl_ConvertPtr in hamlibtcl_wrap.o
ld: symbol(s) not found for architecture x86_64
```

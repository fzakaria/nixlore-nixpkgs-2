From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gmic
Date: Sun, 19 Feb 2023 05:07:45 +0000
Message-ID: <217082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217082
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *gmic* from `master`

### Build log
```
/nix/store/cfdmgiycczhapzxgqg5m5y8a42lc7lak-cimg-3.2.1/include/CImg.h:32463:14: note:   candidate expects 7 arguments, 6 provided
/build/source/src/gmic.cpp: In instantiation of 'gmic_library::gmic_image<T>& gmic_library::gmic_image<T>::rol(const char*, gmic_library::gmic_list<T>&) [with T = float]':
/build/source/src/gmic.cpp:11742:9:   required from 'gmic& gmic::_run(const gmic_library::gmic_list<char>&, unsigned int&, gmic_library::gmic_list<T>&, gmic_library::gmic_list<char>&, gmic_library::gmic_list<T>&, >
/build/source/src/gmic.cpp:5406:14:   required from 'gmic& gmic::_run(const gmic_library::gmic_list<char>&, gmic_library::gmic_list<T>&, gmic_library::gmic_list<char>&) [with T = float]'
/build/source/src/gmic.cpp:4483:9:   required from 'gmic& gmic::_gmic(const char*, gmic_library::gmic_list<T>&, gmic_library::gmic_list<char>&, const char*, bool, float*, bool*) [with T = float]'
/build/source/src/gmic.cpp:2901:15:   required from here
/build/source/src/gmic.cpp:1767:28: error: no matching function for call to 'gmic_library::gmic_image<float>::_fill(const char* const&, bool, int, gmic_library::gmic_list<float>*, const char [4], gmic_library::gmi>
 1767 |   return rol((+*this)._fill(expression,true,1,&images,"rol",this));
      |              ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/cfdmgiycczhapzxgqg5m5y8a42lc7lak-cimg-3.2.1/include/CImg.h:32463:14: note: candidate: 'gmic_library::gmic_image<T>& gmic_library::gmic_image<T>::_fill(const char*, bool, unsigned int, gmic_library::gmic>
32463 |     CImg<T>& _fill(const char *const expression, const bool repeat_values, const unsigned int mode,
      |              ^~~~~
/nix/store/cfdmgiycczhapzxgqg5m5y8a42lc7lak-cimg-3.2.1/include/CImg.h:32463:14: note:   candidate expects 7 arguments, 6 provided
/build/source/src/gmic.cpp: In instantiation of 'gmic_library::gmic_image<T>& gmic_library::gmic_image<T>::ror(const char*, gmic_library::gmic_list<T>&) [with T = float]':
/build/source/src/gmic.cpp:11755:9:   required from 'gmic& gmic::_run(const gmic_library::gmic_list<char>&, unsigned int&, gmic_library::gmic_list<T>&, gmic_library::gmic_list<char>&, gmic_library::gmic_list<T>&, >
/build/source/src/gmic.cpp:5406:14:   required from 'gmic& gmic::_run(const gmic_library::gmic_list<char>&, gmic_library::gmic_list<T>&, gmic_library::gmic_list<char>&) [with T = float]'
/build/source/src/gmic.cpp:4483:9:   required from 'gmic& gmic::_gmic(const char*, gmic_library::gmic_list<T>&, gmic_library::gmic_list<char>&, const char*, bool, float*, bool*) [with T = float]'
/build/source/src/gmic.cpp:2901:15:   required from here
/build/source/src/gmic.cpp:1771:28: error: no matching function for call to 'gmic_library::gmic_image<float>::_fill(const char* const&, bool, int, gmic_library::gmic_list<float>*, const char [4], gmic_library::gmi>
 1771 |   return ror((+*this)._fill(expression,true,1,&images,"ror",this));
      |              ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/cfdmgiycczhapzxgqg5m5y8a42lc7lak-cimg-3.2.1/include/CImg.h:32463:14: note: candidate: 'gmic_library::gmic_image<T>& gmic_library::gmic_image<T>::_fill(const char*, bool, unsigned int, gmic_library::gmic>
32463 |     CImg<T>& _fill(const char *const expression, const bool repeat_values, const unsigned int mode,
      |              ^~~~~
/nix/store/cfdmgiycczhapzxgqg5m5y8a42lc7lak-cimg-3.2.1/include/CImg.h:32463:14: note:   candidate expects 7 arguments, 6 provided
/build/source/src/gmic.cpp: In instantiation of 'gmic_library::gmic_image<T>& gmic_library::gmic_image<T>::operator_minuseq(const char*, gmic_library::gmic_list<T>&) [with T = float]':
/build/source/src/gmic.cpp:12356:9:   required from 'gmic& gmic::_run(const gmic_library::gmic_list<char>&, unsigned int&, gmic_library::gmic_list<T>&, gmic_library::gmic_list<char>&, gmic_library::gmic_list<T>&, >
/build/source/src/gmic.cpp:5406:14:   required from 'gmic& gmic::_run(const gmic_library::gmic_list<char>&, gmic_library::gmic_list<T>&, gmic_library::gmic_list<char>&) [with T = float]'
/build/source/src/gmic.cpp:4483:9:   required from 'gmic& gmic::_gmic(const char*, gmic_library::gmic_list<T>&, gmic_library::gmic_list<char>&, const char*, bool, float*, bool*) [with T = float]'
/build/source/src/gmic.cpp:2901:15:   required from here
/build/source/src/gmic.cpp:1666:35: error: no matching function for call to 'gmic_library::gmic_image<float>::_fill(const char* const&, bool, int, gmic_library::gmic_list<float>*, const char [11], gmic_library::gm>
 1666 |   return operator-=((+*this)._fill(expression,true,1,&images,"operator-=",this));
      |                     ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/cfdmgiycczhapzxgqg5m5y8a42lc7lak-cimg-3.2.1/include/CImg.h:32463:14: note: candidate: 'gmic_library::gmic_image<T>& gmic_library::gmic_image<T>::_fill(const char*, bool, unsigned int, gmic_library::gmic>
32463 |     CImg<T>& _fill(const char *const expression, const bool repeat_values, const unsigned int mode,
      |              ^~~~~
/nix/store/cfdmgiycczhapzxgqg5m5y8a42lc7lak-cimg-3.2.1/include/CImg.h:32463:14: note:   candidate expects 7 arguments, 6 provided
/build/source/src/gmic.cpp: In instantiation of 'gmic_library::gmic_image<T>& gmic_library::gmic_image<T>::operator_xoreq(const char*, gmic_library::gmic_list<T>&) [with T = float]':
/build/source/src/gmic.cpp:13753:9:   required from 'gmic& gmic::_run(const gmic_library::gmic_list<char>&, unsigned int&, gmic_library::gmic_list<T>&, gmic_library::gmic_list<char>&, gmic_library::gmic_list<T>&, >
/build/source/src/gmic.cpp:5406:14:   required from 'gmic& gmic::_run(const gmic_library::gmic_list<char>&, gmic_library::gmic_list<T>&, gmic_library::gmic_list<char>&) [with T = float]'
/build/source/src/gmic.cpp:4483:9:   required from 'gmic& gmic::_gmic(const char*, gmic_library::gmic_list<T>&, gmic_library::gmic_list<char>&, const char*, bool, float*, bool*) [with T = float]'
/build/source/src/gmic.cpp:2901:15:   required from here
/build/source/src/gmic.cpp:1712:35: error: no matching function for call to 'gmic_library::gmic_image<float>::_fill(const char* const&, bool, int, gmic_library::gmic_list<float>*, const char [11], gmic_library::gm>
 1712 |   return operator^=((+*this)._fill(expression,true,1,&images,"operator^=",this));
      |                     ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/cfdmgiycczhapzxgqg5m5y8a42lc7lak-cimg-3.2.1/include/CImg.h:32463:14: note: candidate: 'gmic_library::gmic_image<T>& gmic_library::gmic_image<T>::_fill(const char*, bool, unsigned int, gmic_library::gmic>
32463 |     CImg<T>& _fill(const char *const expression, const bool repeat_values, const unsigned int mode,
      |              ^~~~~
/nix/store/cfdmgiycczhapzxgqg5m5y8a42lc7lak-cimg-3.2.1/include/CImg.h:32463:14: note:   candidate expects 7 arguments, 6 provided
```
### Additional context

There are more of those function arity errors, but just a small sample since they're the same. I'm going to assume #217015 pull in today has something to do with it.

### Notify maintainers

no maintainer? @AndersonTorres merged #217015 and it shows failures for gmic. gmic is used for me in GIMP and darktable.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12, NixOS, 23.05 (Stoat), 23.05.20230218.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(toastal): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217082

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencc: 1.0.6 -> 1.1.2
Date: Fri, 04 Jun 2021 09:09:06 +0000
Message-ID: <125606.c854504967@nixpkgs.nixlore.dev>
In-Reply-To: <125606@nixpkgs.nixlore.dev>
References: <125606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125606#issuecomment-854504967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 125606` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build and are new build failures:

- brise: log was empty
- fcitx-engines.rime: log was empty
- fcitx5-rime: log was empty
- ibus-engines.rime: log was empty
- librime: log was empty

3 packages built:

- fcitx5-chinese-addons
- goldendict
- opencc

----

libprime log:
```
       > [ 77%] Building CXX object src/CMakeFiles/rime.dir/rime/lever/user_dict_manager.cc.o
       > /build/source/src/rime/gear/simplifier.cc: In member function 'bool rime::Opencc::ConvertWord(const string&, std::vector<std::__cxx11::basic_string<char> >*)':
       > /build/source/src/rime/gear/simplifier.cc:57:46: error: cannot convert 'std::__cxx11::basic_string<char>' to 'const char*' in initialization
       >    57 |       for (const char* value : entry->Values()) {
       >       |                                              ^
       > make[2]: *** [src/CMakeFiles/rime.dir/build.make:1213: src/CMakeFiles/rime.dir/rime/gear/simplifier.cc.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > In file included from include/boost/config/header_deprecated.hpp:18,
       >                  from include/boost/pending/integer_log2.hpp:5,
       >                  from include/boost/random/detail/integer_log2.hpp:19,
       >                  from include/boost/random/detail/large_arithmetic.hpp:19,
       >                  from include/boost/random/detail/const_mod.hpp:23,
       >                  from include/boost/random/detail/seed_impl.hpp:26,
       >                  from include/boost/random/mersenne_twister.hpp:30,
       >                  from include/boost/uuid/random_generator.hpp:17,
       >                  from /build/source/src/rime/lever/deployment_tasks.cc:10:
       > include/boost/pending/integer_log2.hpp:7:1: note: '#pragma message: This header is deprecated. Use <boost/integer/integer_log2.hpp> instead.'
       > make[1]: *** [CMakeFiles/Makefile2:212: src/CMakeFiles/rime.dir/all] Error 2
       > make: *** [Makefile:160: all] Error 2
       For full logs, run 'nix log /nix/store/9m5mw6qd7qwi1knivmzxhpsw6mav9wnf-librime-1.5.3.drv'.
```

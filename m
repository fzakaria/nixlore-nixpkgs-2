From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vita3k: init at 2022-10-09
Date: Wed, 12 Oct 2022 10:47:12 +0000
Message-ID: <195556.c1275963960@nixpkgs.nixlore.dev>
In-Reply-To: <195556@nixpkgs.nixlore.dev>
References: <195556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195556#issuecomment-1275963960
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add to my previously sent derivation's `postPatch`:
```sh
    # Use user-writable path for writing new files
    for fil in vita3k/{util/src/util,config/src/config,io/src/io}.cpp; do
      substituteInPlace $fil \
        --replace 'root_paths.get_base_path()' 'root_paths.get_pref_path()' \
        --replace 'base_path /' 'pref_path /'
    done
```
This will write logs, config data and shader caches to `~/.local/share/Vita3K/Vita3K` instead of the binary's dir. Not perfect but better than before.

First launch setup will start from the store now, though it has some problems:

- Installing any firmware file (`Download Firmware` links to an official Sony page for a Vita system update, so I figured I could at least give that a try) will throw a C++ exception at the end: https://github.com/Vita3K/Vita3K/issues/2113
```
terminate called after throwing an instance of 'std::logic_error'
  what():  basic_string::_M_construct null not valid

Thread 1 "Vita3K" received signal SIGABRT, Aborted.
0x00007ffff771fc1f in __pthread_kill_implementation () from /nix/store/lxpdbaazqd2s79jx6lngr8nak2rjdaq1-glibc-2.34-210/lib/libc.so.6
(gdb) bt
#0  0x00007ffff771fc1f in __pthread_kill_implementation () from /nix/store/lxpdbaazqd2s79jx6lngr8nak2rjdaq1-glibc-2.34-210/lib/libc.so.6
#1  0x00007ffff76d5042 in raise () from /nix/store/lxpdbaazqd2s79jx6lngr8nak2rjdaq1-glibc-2.34-210/lib/libc.so.6
#2  0x00007ffff76c049c in abort () from /nix/store/lxpdbaazqd2s79jx6lngr8nak2rjdaq1-glibc-2.34-210/lib/libc.so.6
#3  0x0000000000491873 in __gnu_cxx::__verbose_terminate_handler() [clone .cold] ()
#4  0x0000000001331cfa in __cxxabiv1::__terminate(void (*)()) ()
#5  0x0000000001331d65 in std::terminate() ()
#6  0x0000000001331eb8 in __cxa_throw ()
#7  0x0000000000493026 in std::__throw_logic_error(char const*) ()
#8  0x000000000073fadc in std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char const*> (
    this=0x7fffffff9748, __beg=0x0, __end=<optimized out>)
    at /nix/store/2lr0fc0ak8rwj0k8n3shcyz1hz63wzma-gcc-11.3.0/include/c++/11.3.0/bits/basic_string.tcc:212
#9  std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> > (
    this=0x7fffffff9748, __s=0x0, __a=...)
    at /nix/store/2lr0fc0ak8rwj0k8n3shcyz1hz63wzma-gcc-11.3.0/include/c++/11.3.0/bits/basic_string.h:539
#10 gui::draw_firmware_install_dialog (gui=..., emuenv=...) at /build/source/vita3k/gui/src/firmware_install_dialog.cpp:126
#11 0x00000000006b5c02 in gui::draw_initial_setup (gui=..., emuenv=...) at /build/source/vita3k/gui/src/initial_setup.cpp:161
#12 0x0000000000578e37 in main (argc=<optimized out>, argv=0x7fffffffb508) at /build/source/vita3k/main.cpp:202
```
- At the end of initial setup (you don't need to install any firmware, just keep clicking next), it restarts the application and kicks you back into initial setup. After completing the setup once, open `~/.local/share/Vita3K/Vita3K/config.yml` and edit `initial-setup: false` to `initial-setup: true` to fix this. (Upstream bug? dunno)

![Bildschirmfoto von 2022-10-12 12-42-04](https://user-images.githubusercontent.com/23431373/195323078-89934c11-4b3d-4508-9052-5eabb871d7f9.png)

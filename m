From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling Nix is incomplete
Date: Mon, 14 Dec 2020 09:16:25 +0000
Message-ID: <106415.c744299775@nixpkgs.nixlore.dev>
In-Reply-To: <106415@nixpkgs.nixlore.dev>
References: <106415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106415#issuecomment-744299775
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I tried to cross-compile nixUnstable, my channel has the commit at https://github.com/NixOS/nix/commit/79aa7d95183cbe6c0d786965f0dbff414fd1aa67, and the build fails:

build log
```
/nix/store/bfnd0jymd687lz50lmg5h33vy802w4f6-armv7l-unknown-linux-gnueabihf-stage-final-gcc-debug-9.3.0/armv7l-unknown-linux-gnueabihf/include/c++/9.3.0/bits/vector.tcc: In member function 'void std::vector<_Tp, _Alloc>::_M_realloc_insert(std::vector<_Tp, _Alloc>::iterator, _Args&& ...) [with _Args = {const nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long long int, long long unsigned int, double, std::allocator, nlohmann::adl_serializer>&}; _Tp = nlohmann::basic_json<>; _Alloc = std::allocator<nlohmann::basic_json<> >]':
/nix/store/bfnd0jymd687lz50lmg5h33vy802w4f6-armv7l-unknown-linux-gnueabihf-stage-final-gcc-debug-9.3.0/armv7l-unknown-linux-gnueabihf/include/c++/9.3.0/bits/vector.tcc:426:7: note: parameter passing for argument of type 'std::vector<nlohmann::basic_json<>, std::allocator<nlohmann::basic_json<> > >::iterator' {aka '__gnu_cxx::__normal_iterator<nlohmann::basic_json<>*, std::vector<nlohmann::basic_json<>, std::allocator<nlohmann::basic_json<> > > >'} changed in GCC 7.1
  426 |       vector<_Tp, _Alloc>::
      |       ^~~~~~~~~~~~~~~~~~~
In file included from /nix/store/bfnd0jymd687lz50lmg5h33vy802w4f6-armv7l-unknown-linux-gnueabihf-stage-final-gcc-debug-9.3.0/armv7l-unknown-linux-gnueabihf/include/c++/9.3.0/vector:67,
                 from src/libutil/types.hh:9,
                 from src/libutil/util.hh:3,
                 from src/nix/installables.hh:3,
                 from src/nix/command.hh:3,
                 from src/nix/profile.cc:1:
/nix/store/bfnd0jymd687lz50lmg5h33vy802w4f6-armv7l-unknown-linux-gnueabihf-stage-final-gcc-debug-9.3.0/armv7l-unknown-linux-gnueabihf/include/c++/9.3.0/bits/stl_vector.h: In member function 'std::string ProfileManifest::toJSON(nix::Store&) const':
/nix/store/bfnd0jymd687lz50lmg5h33vy802w4f6-armv7l-unknown-linux-gnueabihf-stage-final-gcc-debug-9.3.0/armv7l-unknown-linux-gnueabihf/include/c++/9.3.0/bits/stl_vector.h:1195:4: note: parameter passing for argument of type '__gnu_cxx::__normal_iterator<nlohmann::basic_json<>*, std::vector<nlohmann::basic_json<>, std::allocator<nlohmann::basic_json<> > > >' changed in GCC 7.1
 1195 |    _M_realloc_insert(end(), __x);
      |    ^~~~~~~~~~~~~~~~~
In file included from /nix/store/bfnd0jymd687lz50lmg5h33vy802w4f6-armv7l-unknown-linux-gnueabihf-stage-final-gcc-debug-9.3.0/armv7l-unknown-linux-gnueabihf/include/c++/9.3.0/vector:72,
                 from src/libutil/types.hh:9,
                 from src/libutil/util.hh:3,
                 from src/nix/installables.hh:3,
                 from src/nix/command.hh:3,
                 from src/nix/profile.cc:1:
/nix/store/bfnd0jymd687lz50lmg5h33vy802w4f6-armv7l-unknown-linux-gnueabihf-stage-final-gcc-debug-9.3.0/armv7l-unknown-linux-gnueabihf/include/c++/9.3.0/bits/vector.tcc: In member function 'bool nlohmann::detail::parser<BasicJsonType>::sax_parse_internal(SAX*) [with SAX = nlohmann::detail::json_sax_dom_parser<nlohmann::basic_json<> >; BasicJsonType = nlohmann::basic_json<>]':
/nix/store/bfnd0jymd687lz50lmg5h33vy802w4f6-armv7l-unknown-linux-gnueabihf-stage-final-gcc-debug-9.3.0/armv7l-unknown-linux-gnueabihf/include/c++/9.3.0/bits/vector.tcc:121:4: note: parameter passing for argument of type '__gnu_cxx::__normal_iterator<nlohmann::basic_json<>*, std::vector<nlohmann::basic_json<>, std::allocator<nlohmann::basic_json<> > > >' changed in GCC 7.1
  121 |    _M_realloc_insert(end(), std::forward<_Args>(__args)...);
      |    ^~~~~~~~~~~~~~~~~
builder for '/nix/store/0hjwyakp5vwmxcv980bwac3j839d15kn-nix-2.4pre20201118_79aa7d9-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 2
error: build of '/nix/store/0hjwyakp5vwmxcv980bwac3j839d15kn-nix-2.4pre20201118_79aa7d9-armv7l-unknown-linux-gnueabihf.drv' failed
```

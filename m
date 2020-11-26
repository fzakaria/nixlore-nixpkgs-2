From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt: 7.1.2 -> 7.1.3
Date: Thu, 26 Nov 2020 08:05:43 +0000
Message-ID: <104969.c734140947@nixpkgs.nixlore.dev>
In-Reply-To: <104969@nixpkgs.nixlore.dev>
References: <104969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104969#issuecomment-734140947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 104969` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gerbera

  25 packages built:

- adlplug
- bear
- d-seams
- fmt (fmt_7)
- kodi
- kodi-gbm
- kodi-wayland
- kodiGBM
- kodiPlain (kodiPlugins.kodi)
- kodiPlainWayland
- kodiPlugins.inputstream-adaptive
- kodiPlugins.joystick
- kodiPlugins.kodi-platform
- kodiPlugins.pvr-hdhomerun
- kodiPlugins.pvr-hts
- kodiPlugins.pvr-iptvsimple
- kodiPlugins.steam-controller
- kodiPlugins.vfs-libarchive
- kodiPlugins.vfs-sftp
- mkvtoolnix
- mkvtoolnix-cli
- mpvScripts.convert
- opnplug
- pcsx2
- waybar

gerbera:
```
In file included from /build/source/src/util/tools.cc:66:
/nix/store/vdm92gzp9ffmdl8rhqp3ahipcvbv7n1n-fmt-7.1.3-dev/include/fmt/ostream.h: In function 'void fmt::v7::print(std::basic_ostream<Char>&, const S&, Args&& ...)':
/nix/store/vdm92gzp9ffmdl8rhqp3ahipcvbv7n1n-fmt-7.1.3-dev/include/fmt/ostream.h:173:15: error: 'make_args_checked' is not a member of 'fmt'
  173 |          fmt::make_args_checked<Args...>(format_str, args...));
      |               ^~~~~~~~~~~~~~~~~
/nix/store/vdm92gzp9ffmdl8rhqp3ahipcvbv7n1n-fmt-7.1.3-dev/include/fmt/ostream.h:173:37: error: expected primary-expression before '...' token
  173 |          fmt::make_args_checked<Args...>(format_str, args...));
      |                                     ^~~
/nix/store/vdm92gzp9ffmdl8rhqp3ahipcvbv7n1n-fmt-7.1.3-dev/include/fmt/ostream.h: In instantiation of 'void fmt::v7::detail::format_value(fmt::v7::detail::buffer<Char>&, const T&, fmt::v7::detail::locale_ref) [with Char = char; T = std::filesystem::__cxx11::path]':
/nix/store/vdm92gzp9ffmdl8rhqp3ahipcvbv7n1n-fmt-7.1.3-dev/include/fmt/ostream.h:138:17:   required from 'OutputIt fmt::v7::detail::fallback_formatter<T, Char, typename std::enable_if<fmt::v7::detail::is_streamable<T, Char>::value, void>::type>::format(const T&, fmt::v7::basic_format_context<OutputIt, Char>&) [with OutputIt = std::back_insert_iterator<fmt::v7::detail::buffer<char> >; T = std::filesystem::__cxx11::path; Char = char; typename std::enable_if<fmt::v7::detail::is_streamable<T, Char>::value, void>::type = void]'
/nix/store/r6s0i2h07ja7addcwbn2sivlrm8znfx8-spdlog-1.8.1/include/spdlog/fmt/bundled/core.h:949:5:   required from 'static void fmt::v7::detail::value<Context>::format_custom_arg(const void*, typename Context::parse_context_type&, Context&) [with T = std::filesystem::__cxx11::path; Formatter = fmt::v7::detail::fallback_formatter<std::filesystem::__cxx11::path, char, void>; Context = fmt::v7::basic_format_context<std::back_insert_iterator<fmt::v7::detail::buffer<char> >, char>; typename Context::parse_context_type = fmt::v7::basic_format_parse_context<char>]'
/nix/store/r6s0i2h07ja7addcwbn2sivlrm8znfx8-spdlog-1.8.1/include/spdlog/fmt/bundled/core.h:935:19:   required from 'fmt::v7::detail::value<Context>::value(const T&) [with T = std::filesystem::__cxx11::path; Context = fmt::v7::basic_format_context<std::back_insert_iterator<fmt::v7::detail::buffer<char> >, char>]'
/nix/store/r6s0i2h07ja7addcwbn2sivlrm8znfx8-spdlog-1.8.1/include/spdlog/fmt/bundled/core.h:1259:39:   required from 'fmt::v7::detail::value<Context> fmt::v7::detail::make_arg(const T&) [with bool IS_PACKED = true; Context = fmt::v7::basic_format_context<std::back_insert_iterator<fmt::v7::detail::buffer<char> >, char>; fmt::v7::detail::type <anonymous> = fmt::v7::detail::type::custom_type; T = std::filesystem::__cxx11::path; typename std::enable_if<IS_PACKED, int>::type <anonymous> = 0]'
/nix/store/r6s0i2h07ja7addcwbn2sivlrm8znfx8-spdlog-1.8.1/include/spdlog/fmt/bundled/core.h:1410:64:   required from 'fmt::v7::format_arg_store<Context, Args>::format_arg_store(const Args& ...) [with Context = fmt::v7::basic_format_context<std::back_insert_iterator<fmt::v7::detail::buffer<char> >, char>; Args = {const std::filesystem::__cxx11::path}]'
/nix/store/r6s0i2h07ja7addcwbn2sivlrm8znfx8-spdlog-1.8.1/include/spdlog/fmt/bundled/core.h:1764:18:   required from 'fmt::v7::format_arg_store<fmt::v7::basic_format_context<std::back_insert_iterator<fmt::v7::detail::buffer<Char> >, Char>, fmt::v7::remove_reference_t<Args>...> fmt::v7::detail::make_args_checked(const S&, fmt::v7::remove_reference_t<Args>& ...) [with Args = {const std::filesystem::__cxx11::path&}; S = char [32]; Char = char]'
/nix/store/r6s0i2h07ja7addcwbn2sivlrm8znfx8-spdlog-1.8.1/include/spdlog/fmt/bundled/core.h:1835:57:   required from 'std::__cxx11::basic_string<_CharT> fmt::v7::format(const S&, Args&& ...) [with S = char [32]; Args = {const std::filesystem::__cxx11::path&}; Char = char]'
/build/source/src/util/tools.cc:530:9:   required from here
/nix/store/vdm92gzp9ffmdl8rhqp3ahipcvbv7n1n-fmt-7.1.3-dev/include/fmt/ostream.h:116:7: error: 'class fmt::v7::detail::buffer<char>' has no member named 'try_resize'; did you mean 'resize'?  116 |   buf.try_resize(buf.size());
      |   ~~~~^~~~~~~~~~
      |   resize
make[2]: *** [CMakeFiles/libgerbera.dir/build.make:1005: CMakeFiles/libgerbera.dir/src/util/tools.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:124: CMakeFiles/libgerbera.dir/all] Error 2
make: *** [Makefile:149: all] Error 2
```
Already broken on master.

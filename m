From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plfit: 0.9.3 -> 0.9.4
Date: Thu, 18 Aug 2022 14:25:38 +0000
Message-ID: <187097.c1219562000@nixpkgs.nixlore.dev>
In-Reply-To: <187097@nixpkgs.nixlore.dev>
References: <187097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187097#issuecomment-1219562000
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 187097` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- python310Packages.scikit-tda
- python310Packages.skytemple-dtef
- python310Packages.skytemple-files
- python310Packages.skytemple-ssb-debugger
- python39Packages.scikit-tda
- python39Packages.skytemple-dtef
- python39Packages.skytemple-files
- python39Packages.skytemple-ssb-debugger
- skytemple

  1 package failed to build:

- hal-hardware-analyzer

  7 packages built:

- igraph
- python310Packages.explorerscript
- python310Packages.igraph
- python310Packages.kmapper
- python39Packages.explorerscript
- python39Packages.igraph
- python39Packages.kmapper

The hal-hardware-analyzer error doesn't seem related to this:
```
In file included from /tmp/nix-build-hal-hardware-analyzer-3.3.0.drv-0/source/plugins/netlist_simulator/src/netlist_simulator.cpp:6:
In file included from /tmp/nix-build-hal-hardware-analyzer-3.3.0.drv-0/source/include/hal_core/utilities/log.h:42:
In file included from /nix/store/hkqdf7mwjgm6kv0pbcijvbrli4hx71z2-spdlog-1.10.0-dev/include/spdlog/sinks/base_sink.h:12:
In file included from /nix/store/hkqdf7mwjgm6kv0pbcijvbrli4hx71z2-spdlog-1.10.0-dev/include/spdlog/common.h:45:
In file included from /nix/store/hkqdf7mwjgm6kv0pbcijvbrli4hx71z2-spdlog-1.10.0-dev/include/spdlog/fmt/fmt.h:27:
/nix/store/clscvpkjgr5fww59h38ac8zgxdr779a2-fmt-8.1.1-dev/include/fmt/core.h:1727:3: error: static_assert failed due to requirement 'formattable' "Cannot format an argument. To make type T formattable pro
  static_assert(
  ^
/nix/store/clscvpkjgr5fww59h38ac8zgxdr779a2-fmt-8.1.1-dev/include/fmt/core.h:1853:23: note: in instantiation of function template specialization 'fmt::v8::detail::make_arg<true, fmt::v8::basic_format_cont
        data_{detail::make_arg<
                      ^
/nix/store/clscvpkjgr5fww59h38ac8zgxdr779a2-fmt-8.1.1-dev/include/fmt/core.h:1872:10: note: in instantiation of function template specialization 'fmt::v8::format_arg_store<fmt::v8::basic_format_context<fm
  return {std::forward<Args>(args)...};
         ^
/nix/store/hkqdf7mwjgm6kv0pbcijvbrli4hx71z2-spdlog-1.10.0-dev/include/spdlog/logger.h:370:52: note: in instantiation of function template specialization 'fmt::v8::make_format_args<fmt::v8::basic_format_co
            fmt::detail::vformat_to(buf, fmt, fmt::make_format_args(std::forward<Args>(args)...));
                                                   ^
/nix/store/hkqdf7mwjgm6kv0pbcijvbrli4hx71z2-spdlog-1.10.0-dev/include/spdlog/logger.h:90:9: note: in instantiation of function template specialization 'spdlog::logger::log_<hal::AsyncSetResetBehavior &>'
        log_(loc, lvl, fmt, std::forward<Args>(args)...);
        ^
/nix/store/hkqdf7mwjgm6kv0pbcijvbrli4hx71z2-spdlog-1.10.0-dev/include/spdlog/logger.h:96:9: note: in instantiation of function template specialization 'spdlog::logger::log<hal::AsyncSetResetBehavior &>' r
        log(source_loc{}, lvl, fmt, std::forward<Args>(args)...);
        ^
/nix/store/hkqdf7mwjgm6kv0pbcijvbrli4hx71z2-spdlog-1.10.0-dev/include/spdlog/logger.h:170:9: note: in instantiation of function template specialization 'spdlog::logger::log<hal::AsyncSetResetBehavior &>'
        log(level::err, fmt, std::forward<Args>(args)...);
        ^
/tmp/nix-build-hal-hardware-analyzer-3.3.0.drv-0/source/plugins/netlist_simulator/src/netlist_simulator.cpp:653:9: note: in instantiation of function template specialization 'spdlog::logger::error<hal::As
        log_error("netlist_simulator", "unsupported set/reset behavior {}.", behavior);
        ^
/tmp/nix-build-hal-hardware-analyzer-3.3.0.drv-0/source/include/hal_core/utilities/log.h:75:55: note: expanded from macro 'log_error'
#define log_error(channel, ...) LOG_CHANNEL(channel)->error("[" __FILE__ ":" STRINGIFY(__LINE__) "] " __VA_ARGS__)
                                                      ^
1 warning and 1 error generated.
```

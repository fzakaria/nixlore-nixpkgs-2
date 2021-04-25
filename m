From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumneko-lua-language-server: darwin support
Date: Sun, 25 Apr 2021 01:05:54 +0000
Message-ID: <120527.c826184154@nixpkgs.nixlore.dev>
In-Reply-To: <120527@nixpkgs.nixlore.dev>
References: <120527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120527#issuecomment-826184154
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that this is not going to build until after the 10.12 SDK is bumped to a newer version:
```
error: builder for '/nix/store/8w6mvlk0sbq0pxvjd7gyb8b5lj31w3rd-sumneko-lua-language-server-1.20.2.drv' failed with exit code 1;
       last 10 log lines:
       >   const auto& vargs = fmt::make_args_checked<Args...>(format_str, args...);
       >                            ^
       > 3rd/bee.lua/bee/fsevent/fsevent_osx.cpp:163:26: note: in instantiation of function template specialization 'fmt::v7::format<char [12], int &, char, 0>' requested here
       >                     fmt::format("remove `{}`", arg.m_id)
       >                          ^
       > 3rd/bee.lua/bee/nonstd/fmt/core.h:1426:41: note: candidate template ignored: invalid explicitly-specified argument for template parameter 'Context'
       > FMT_CONSTEXPR basic_format_arg<Context> make_arg(const T& value) {
       >                                         ^
       > 3 errors generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/8w6mvlk0sbq0pxvjd7gyb8b5lj31w3rd-sumneko-lua-language-server-1.20.2.drv'.
```
See: https://github.com/sumneko/lua-language-server/issues/141

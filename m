From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb: 4.0, 4.2, 4.4 and 5.0 broken at master
Date: Sat, 07 May 2022 21:29:52 +0000
Message-ID: <171928.c1120294131@nixpkgs.nixlore.dev>
In-Reply-To: <171928@nixpkgs.nixlore.dev>
References: <171928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171928#issuecomment-1120294131
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `mongodb-4_0` and `mongodb-4_2` are also broken.
>
> `mongodb-4_0` error
> ```
> In file included from /nix/store/bd9k3zwm0b3p8k3qw0nlk71vzfa5hn8n-glibc-2.34-115-dev/include/signal.h:328,
>                  from /nix/store/1wbkdhc44n09f6mhdw7y0d8dlkck29m9-gcc-11.2.0/include/c++/11.2.0/csignal:42,
>                  from src/mongo/stdx/thread.h:34,
>                  from src/mongo/db/client.h:46,
>                  from src/mongo/db/commands.h:43,
>                  from src/mongo/db/stats/operation_latency_histogram.h:34,
>                  from src/mongo/db/stats/operation_latency_histogram.cpp:33:
> src/mongo/stdx/thread.h:109:56: error: call to non-'constexpr' function 'long int sysconf(int)'
>   109 |         std::max(kMongoMinSignalStackSize, std::size_t{MINSIGSTKSZ});
>       |                                                        ^~~~~~~~~~~
> In file included from include/boost/config/stdlib/libstdcpp3.hpp:78,
>                  from include/boost/config.hpp:48,
>                  from include/boost/core/addressof.hpp:17,
>                  from include/boost/optional/optional.hpp:28,
>                  from include/boost/optional.hpp:15,
>                  from src/mongo/db/commands.h:33,
>                  from src/mongo/db/stats/operation_latency_histogram.h:34,
>                  from src/mongo/db/stats/operation_latency_histogram.cpp:33:
> /nix/store/bd9k3zwm0b3p8k3qw0nlk71vzfa5hn8n-glibc-2.34-115-dev/include/unistd.h:640:17: note: 'long int sysconf(int)' declared here
>   640 | extern long int sysconf (int __name) __THROW;
>       |                 ^~~~~~~
> ```
>
> `mongodb-4_2` error
> ```
> In file included from src/mongo/db/exec/plan_stage.h:35,
>                  from src/mongo/db/query/plan_ranker.h:37,
>                  from src/mongo/db/query/plan_ranker.cpp:39:
> src/mongo/db/exec/plan_stats.h:214:10: error: ‘optional’ in namespace ‘std’ does not name a template type
>   214 |     std::optional<std::string> replanReason;
>       |          ^~~~~~~~
> src/mongo/db/exec/plan_stats.h:41:1: note: ‘std::optional’ is defined in header ‘<optional>’; did you forget to ‘#include <optional>’?
>    40 | #include "mongo/util/container_size_helper.h"
>   +++ |+#include <optional>
>    41 | #include "mongo/util/time_support.h"
> ```
Also for MongoDB v4.0 this patch may be needed:

https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-db/mongodb/files/mongodb-5.0.2-glibc-2.34.patch

From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mongodb: init at 4.4.10, init at 5.0.3, refactor and update tests
Date: Sat, 07 May 2022 00:27:30 +0000
Message-ID: <146324.c1120089746@nixpkgs.nixlore.dev>
In-Reply-To: <146324@nixpkgs.nixlore.dev>
References: <146324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146324#issuecomment-1120089746
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have been superseded by

- #137939

although that also doesn’t work:
```console
$ NIXPKGS_ALLOW_UNFREE=1 nix log --impure nixpkgs#mongodb-4_4
[…]
In file included from src/mongo/db/pipeline/pipeline.h:39,
                 from src/mongo/db/pipeline/sharded_agg_helpers.h:32,
                 from src/mongo/db/pipeline/sharded_agg_helpers.cpp:33:
src/mongo/db/exec/plan_stats.h:214:10: error: ‘optional’ in namespace ‘std’ does not name a template type
  214 |     std::optional<std::string> replanReason;
      |          ^~~~~~~~
src/mongo/db/exec/plan_stats.h:41:1: note: ‘std::optional’ is defined in header ‘<optional>’; did you forget to ‘#include <optional>’?
   40 | #include "mongo/util/container_size_helper.h"
  +++ |+#include <optional>
   41 | #include "mongo/util/time_support.h"
[…]
scons: building terminated because of errors.
build/nixos/mongo/db/pipeline/sharded_agg_helpers.o failed: Error 1

$ NIXPKGS_ALLOW_UNFREE=1 nix log --impure nixpkgs#mongodb-5_0
[…]
Checking for SSLeay_version(0) in C library crypto... no
Couldn't find OpenSSL crypto.h header and library
See /build/mongodb-src-r5.0.7/build/scons/config.log for details
```

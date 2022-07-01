From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fmt_8: 8.0.1 -> 8.1.1
Date: Fri, 01 Jul 2022 16:39:52 +0000
Message-ID: <179584.c1172525403@nixpkgs.nixlore.dev>
In-Reply-To: <179584@nixpkgs.nixlore.dev>
References: <179584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179584#issuecomment-1172525403
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As best I can tell, HAL, iRODS and OpenROAD all have logging functionality that depends on some behavior in spdlog compiled against fmt 8.0 regarding how checks are done on whether a type is formattable. Strange that a minor version bump would break it.

For reference the failure is:
```
/nix/store/dhi96y231nkzg6585d4srpqd2ax28i5l-fmt-8.1.1-dev/include/fmt/core.h:1728:7: error: static assertion failed: Cannot format an argument. To make type T formattable provide a formatter<T> specialization: https://fmt.dev/latest/api.html#udt
fmt-8.1.1-dev/include/fmt/core.h:1728:7: error: static assertion failed: C>
 1728 |       formattable,
      |       ^~~~~~~~~~~
```
I would not consider this blocking from the perspective of OpenROAD, since it is overdue for a version bump anyway. Will see if that solves the issue. I cannot speak for the other packages, though.

From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envoy: 1.19.1 -> 1.21.1
Date: Fri, 25 Feb 2022 01:57:02 +0000
Message-ID: <161752.c1050439414@nixpkgs.nixlore.dev>
In-Reply-To: <161752@nixpkgs.nixlore.dev>
References: <161752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161752#issuecomment-1050439414
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently fails to build with:
```
[4,130 / 4,902] Executing genrule @com_googlesource_chromium_v8//:build; 200s local ... (64 actions, 63 running)
ERROR: /build/source/source/extensions/transport_sockets/tcp_stats/BUILD:12:17: Compiling source/extensions/transport_sockets/tcp_stats/tcp_stats.cc failed: undeclared inclusion(s) in rule '//source/extensions/transport_sockets/tcp_stats:tcp_stats_lib':
this rule is missing dependency declarations for the following files included by 'source/extensions/transport_sockets/tcp_stats/tcp_stats.cc':
  '/nix/store/fvirg0fj7vsvmrgm88an7kyrnfashm2b-linux-headers-5.16/include/linux/tcp.h'
Target //source/exe:envoy-static failed to build
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 263.244s, Critical Path: 208.49s
INFO: 4194 processes: 201 internal, 3993 local.
FAILED: Build did NOT complete successfully
FAILED: Build did NOT complete successfully

builder for '/nix/store/a627jq3wygghcw2wcdwnh2q5darip28d-envoy-1.21.1.drv' failed with exit code 1
```

and I don't think I've ever really used bazel before + #157398

Edit: found a patch, should be fine now

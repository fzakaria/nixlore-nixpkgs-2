From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslogng: 3.38.1 -> 4.4.0
Date: Wed, 27 Sep 2023 19:07:40 +0000
Message-ID: <257696.c1737935222@nixpkgs.nixlore.dev>
In-Reply-To: <257696@nixpkgs.nixlore.dev>
References: <257696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257696#issuecomment-1737935222
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enabled some additional modules, it now configures like this:
```
syslog-ng Open Source Edition 4.4.0 configured
 Edition settings:
  Release type                : stable
  Pretty version              : 4
  Combined vers.              : 4 (4.4.0)
  Package name                : syslog-ng
 Compiler options:
  compiler                    : gcc
  compiler options            :  -O2 -g -pthread   -pthread -I/nix/store/f716sk6ysnygz5nyj2x99s28f4zczc8a-glib-2.76.4-dev/include -I/nix/store/f716sk6ysnygz5nyj2x99s28f4zczc8a-glib-2.76.4-dev/include/glib-2.0 -I/nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib/glib-2.0/include -DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_32 -I$(top_srcdir)/lib/eventlog/src -I$(top_builddir)/lib/eventlog/src -I/nix/store/rlg1js5qkzlpq6gzjsmjlh4zg6zxc105-pcre2-10.42-dev/include -I/nix/store/lqsfdc4p9vax2h55csza9iw46zjpghl6-openssl-3.0.10-dev/include -D_BSD_SOURCE -D_DEFAULT_SOURCE -DHAVE_NET_ETHERNET_H -D_DEFAULT_SOURCE  -I/nix/store/cks6bzb2b5rna07qfqi6j6jqc2cbdz4y-libivykis-0.42.4/include -I/nix/store/yg7a5lch7vhi33xim5z50q98615cmdix-libcap-2.69-dev/include -D_GNU_SOURCE -D_DEFAULT_SOURCE -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64
  C++ enabled                 : yes
  C++ compiler                : g++
  C++ compiler options        :  -O2 -g
  linker flags                :
  prefix                      : /nix/store/kni4n3rsdqbkw5b1gq8glr8wii8jld2s-syslog-ng-4.4.0
  linking mode                : dynamic
  embedded crypto             : no
  __thread keyword            : yes
 Test dependencies:
  Criterion                   : no
  Unit tests                  : no
 Submodules:
  ivykis                      : system
 Features:
  Forced server mode          : yes
  Debug symbols               : no
  GCC profiling               : no
  Memtrace                    : no
  IPV6 support                : yes
  spoof-source support        : yes
  tcp-wrapper support         : no
  Linux capability support    : yes
  Env wrapper support         : no
  systemd support             : yes (unit dir: $(out)/etc/systemd/system)
  systemd-journal support     : system
  JSON support                : yes
 Build options:
  Generate manual pages       : yes
  Install manual pages        : yes
 Modules:
  Module search path          : ${exec_prefix}/lib/syslog-ng
  Sun STREAMS support (module): no
  OpenBSD syslog (module)     : no
  SQL support (module)        : auto
  PACCT module (EXPERIMENTAL) : no
  MongoDB destination (module): yes
  JSON support (module)       : yes
  SMTP support (module)       : yes
  HTTP support (module)       : yes
  AMQP destination (module)   : yes
  STOMP destination (module)  : yes
  MQTT (module)               : yes
  GRPC (module)               : no
  GEOIP2 support (module)     : no
  Redis support (module)      : yes
  Kafka support (module)      : yes
  Riemann destination (module): yes, microseconds: no
  Python                      : yes (pkg-config package: auto, packages: system)
  Python modules              : yes
  Java                        : no
  Java modules                : no
  afsnmp module               : no
  eBPF module                 : no
  native bindings             : auto
```

I couldn't get GRPC to build, so no OpenTelemetry and friends.

However, this should be sufficient for almost any purpose.

Maybe it is worth splitting this package into multiple or creating multiple versions, but for now this should do the trick.

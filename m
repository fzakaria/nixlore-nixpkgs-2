From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capstone: 4.0.2 -> 5.0.1
Date: Fri, 08 Sep 2023 12:58:15 +0000
Message-ID: <252945.r1617434725@nixpkgs.nixlore.dev>
In-Reply-To: <252945@nixpkgs.nixlore.dev>
References: <252945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252945#pullrequestreview-1617434725
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Seems to be generating faulty pkg-config:

```
dev/nixpkgs2 » cat result/lib/pkgconfig/capstone.pc                                                   jade/clipper
prefix=/nix/store/jz826rx3sfdxhf96ql5iybcr86y11hvh-capstone-5.0.1
exec_prefix=${prefix}
libdir=/nix/store/jz826rx3sfdxhf96ql5iybcr86y11hvh-capstone-5.0.1/lib
includedir=/nix/store/jz826rx3sfdxhf96ql5iybcr86y11hvh-capstone-5.0.1/include

Name: capstone
Description: Capstone disassembly engine
Version: 5.0.
URL: https://www.capstone-engine.org/
archive=${libdir}/libcapstone.a
Libs: -L${libdir} -lcapstone
Cflags: -I${includedir}/capstone
archs=
```

note the `Version: 5.0.`

I don't know if this is an upstream bug but it is broken.

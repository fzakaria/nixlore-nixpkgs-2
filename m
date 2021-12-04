From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bpf update: bcc remove linux kernel dep + devendor libbpf again, bpftrace 0.13.0 -> 0.14.0 + remove kernel dep, pahole 1.20 -> 1.22 + remove submodule, libbpf revert 0.6.0 -> 0.5.0 (unusable)
Date: Sat, 04 Dec 2021 09:22:12 +0000
Message-ID: <148535.c985997372@nixpkgs.nixlore.dev>
In-Reply-To: <148535@nixpkgs.nixlore.dev>
References: <148535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148535#issuecomment-985997372
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I keep missing your last reply when I send mine so I'll recap once and hope this is clearer, we have (at least) three btf.h headers:

- the linux kernel provides (path in kernel sources) `./include/uapi/linux/btf.h` which is installed through glibc, that provides the enum with `BTF_KIND_FLOAT` - it's normally installed in `<include path>/linux/btf.h`
- libbpf has https://github.com/libbpf/libbpf/blob/master/include/uapi/linux/btf.h which is the same, but in a version that'll always work with itself (not installed currently)
- libbpf also provides and installs https://github.com/libbpf/libbpf/blob/master/src/btf.h (usually installed in `<include path>/bpf/btf.h`) , which uses values such as `BTF_KIND_FLOAT`

> So as long as we just install this header file and build bpf packages without other linux kernel headers, we should be good to go.

Yes, I think that'll fix most of the problems we've had with libbpf over the past few years

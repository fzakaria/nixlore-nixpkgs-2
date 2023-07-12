From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.2.0 -> 1.2.2
Date: Wed, 12 Jul 2023 01:05:18 +0000
Message-ID: <242723.c1631702072@nixpkgs.nixlore.dev>
In-Reply-To: <242723@nixpkgs.nixlore.dev>
References: <242723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242723#issuecomment-1631702072
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a second commit and a v1.2.2, so updated again:

 - [Fix](https://github.com/libbpf/libbpf/commit/f117080307163d7057034341aa8ff6b201041599) possible double-free in USDT-related libbpf code, which happens when libbpf runs out of space in `__bpf_usdt_specs` map due to having too many unique USDT specs. Running out of space can be mitigated by bumping up `BPF_USDT_MAX_SPEC_CNT` define before including `bpf/usdt.bpf.h` header in BPF-side code.
This will prevent the double-free as a side effect (and will make it possible to successfully attach all requested USDTs), which is a recommended work-around for libbpf versions prior to v1.2.2.

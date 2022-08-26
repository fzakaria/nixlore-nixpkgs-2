From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: 0.8.1 -> 1.0.0
Date: Fri, 26 Aug 2022 09:18:26 +0000
Message-ID: <187978.c1228263558@nixpkgs.nixlore.dev>
In-Reply-To: <187978@nixpkgs.nixlore.dev>
References: <187978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187978#issuecomment-1228263558
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems, systemd has no support for libbpf v1.0.0 yet:

Good point; I had a quick look at the symbol list and it's not just bumping the soname: `bpf_create_map`, `bpf_map__resize`, and `bpf_probe_prog_type` got removed.

Can you/do you want to open an issue in their repo?


In the meantime I'm starting to think we might want to just add libbpf 1.0.0 as a new package and let people pick one, that should allow a smoother transition....

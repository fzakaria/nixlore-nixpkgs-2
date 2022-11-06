From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: make libbpf_1 the default libbpf
Date: Sun, 06 Nov 2022 10:34:02 +0000
Message-ID: <199830.c1304769302@nixpkgs.nixlore.dev>
In-Reply-To: <199830@nixpkgs.nixlore.dev>
References: <199830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199830#issuecomment-1304769302
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, the way you based this PR, systemd won't build (on head commit of the PR) and thus many other packages can't be built.

Ah, right. I've just added that commit so tests can be done; it'll need rebasing anyway.

> I wonder if we should rush (parts of) this into 21.11 or not. https://github.com/NixOS/nixpkgs/issues/193585 in the phase where "breaking changes" affecting many packages shouldn't be done (except desktop environments). EDIT: the systemd changes will be in 21.11.

Yeah, the systemd change sneaked in as part of a minor upgrade that brings in some useful fixes, so that will get in.
I don't think we should rush the rest... Well, the bcc/bpftrace upgrades often end up being backported because old bcc tends to break with newer kernels, so that part might make sense (and I've personally been using it for a while so I can attest they work in the newer versions), but we're not getting rid of libbpf 0.8 anyway so I don't think changing the default matters.
Hm. I guess it might make later backports easier?

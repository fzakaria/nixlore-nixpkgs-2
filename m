From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: devendor libbpf
Date: Sat, 18 Sep 2021 21:23:48 +0000
Message-ID: <118121.c922375834@nixpkgs.nixlore.dev>
In-Reply-To: <118121@nixpkgs.nixlore.dev>
References: <118121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118121#issuecomment-922375834
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So libbpf added BTF_KIND_FLOAT support (https://github.com/libbpf/libbpf/commit/471e7c241d30df733e51e75be39040c8da175e42) which requires Linux 5.14, but our glibc headers are pre-5.14 so bcc is failing in staging-next (https://github.com/NixOS/nixpkgs/pull/138268). IMO it would be simplest to revert this so that libbpf is vendored again.

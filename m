From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Purity checking should accept $TMP and not just /tmp
Date: Mon, 07 Sep 2020 19:12:14 +0000
Message-ID: <93560.c688479565@nixpkgs.nixlore.dev>
In-Reply-To: <93560@nixpkgs.nixlore.dev>
References: <93560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93560#issuecomment-688479565
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right... I didn't realize; that script is _not_ using temporary dirs properly.  They should use `mktemp test_reallocarray_XXXXXXXX.c`.  EDIT: tested and [filed upstream](https://github.com/libbpf/libbpf/pull/201), regardless of how we resolve this PR generally.

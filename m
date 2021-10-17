From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable DEBUG_INFO_BTF by default
Date: Sun, 17 Oct 2021 20:17:44 +0000
Message-ID: <141284.c945188267@nixpkgs.nixlore.dev>
In-Reply-To: <141284@nixpkgs.nixlore.dev>
References: <141284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141284#issuecomment-945188267
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One other consequence of `DEBUG_INFO_BTF` is that it is impossible to build a kernel on systems with full 16G of `/tmp` available now. I vote for landing this.

The builddir of kernel I just built does indeed take ~19GiB apparent and ~10GiB lz4'd which is quite a lot.

You can just put that in /var/tmp instead though, or, since you're compiling your own kernel anyways, set btf=no.

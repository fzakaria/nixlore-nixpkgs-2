From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lua: support non-Darwin non-Linux OSes; clean up
Date: Sat, 15 May 2021 07:21:23 +0000
Message-ID: <119860.c841614698@nixpkgs.nixlore.dev>
In-Reply-To: <119860@nixpkgs.nixlore.dev>
References: <119860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119860#issuecomment-841614698
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still a problem.  All liblua.so are under-linked (on standard x86_64-linux at least), missing `-lm` and in 5.1 case also `-ld`.  Adding libs to `lua.pc` instead seems like a poor man's workaround.

EDIT: test by `ldd -r result/lib/*.so`

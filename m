From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aarch64: enable rebootstrap, upgrade to gcc11
Date: Sat, 07 Jan 2023 13:08:29 +0000
Message-ID: <209462.c1374476149@nixpkgs.nixlore.dev>
In-Reply-To: <209462@nixpkgs.nixlore.dev>
References: <209462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209462#issuecomment-1374476149
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extra gcc build is because glibc can't do static linking.  So the bootstrap busybox is built with musl, which gets its own build of gcc.

It's easy to avoid by copying the statically-linked `busybox` from the old bootstrap files to the new one.  I am too tired to add this tonight, I will do it in the morning.

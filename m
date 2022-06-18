From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: have powerpc64le use "ppc64le" to follow PEP600
Date: Sat, 18 Jun 2022 22:38:58 +0000
Message-ID: <168083.c1159576523@nixpkgs.nixlore.dev>
In-Reply-To: <168083@nixpkgs.nixlore.dev>
References: <168083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168083#issuecomment-1159576523
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we also change _PYTHON_SYSCONFIGDATA_NAME? It looks like that still contains "powerpc64le".

Unfotunately Python uses its own taxonomy ("ppc64le") in some places and the autoconf/multiarch taxonomy ("powerpc64le") in other places.  It [looks like](https://github.com/python/cpython/blob/e488e300f5c01289c10906c2e53a8e43d6de32d8/configure.ac#L78) `_PYTHON_SYSCONFIGDATA_NAME` is one of those places where the autoconf/multiarch taxonomy is used.

Wheel names definitely use the python taxonomy, however.

I think this whole two-taxonomies situation is the reason why the build script for python has both `_PYTHON_HOST_PLATFORM` and `_PYTHON_SYSCONFIGDATA_NAME`.

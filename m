From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Tue, 01 Aug 2023 11:54:15 +0000
Message-ID: <245509.c1660160196@nixpkgs.nixlore.dev>
In-Reply-To: <245509@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#issuecomment-1660160196
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> setuptools (pkg_resources) does not need wheel during runtime.

Just to add onto this for clarity, because I didn't know this before I researched, PEP 517 introduces a way for a build backend to declare separate dependencies it needs when used as a build backend separately from when it is used as a library.

> Instead of adding wheel as runtime dependency, can we add it as build dependency by adding it to the build hook. Or does this cause trouble with bootstrapping?

Yeah, we can do it this way too. It does not cause any significant trouble (as far as I can tell). We could special case `wheel` like we do for build's dependencies (i.e. packaging and pyproject-hooks) so that it is built using the bootstrap build instead of the normal build. Everything else stays the same.

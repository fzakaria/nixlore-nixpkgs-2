From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-xdist: Treat --forked problems on darwin
Date: Tue, 04 Oct 2022 02:02:31 +0000
Message-ID: <194308.c1266299469@nixpkgs.nixlore.dev>
In-Reply-To: <194308@nixpkgs.nixlore.dev>
References: <194308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194308#issuecomment-1266299469
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the order that the tests run is different on my machine, and `test_main.py#test_venv_fail` cannot run after another test that enables colors. If I apply https://github.com/pypa/build/pull/519, my error goes away.

It sort of looks to me like running the tests in `test_main.py` in parallel within the same process is not safe because they depend on some static initialization in a module -- so tests can interleave and interfere with each other, but that might not happen enough in practice to matter.

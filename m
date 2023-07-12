From: "mitya57" <mitya57@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libpqxx:_7.7.0_=E2=86=92_7.7.5?=
Date: Wed, 12 Jul 2023 15:49:23 +0000
Message-ID: <242107.c1632789600@nixpkgs.nixlore.dev>
In-Reply-To: <242107@nixpkgs.nixlore.dev>
References: <242107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242107#issuecomment-1632789600
X-GitHub-Login: mitya57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems to break the darwin build
>
> configure: error: This libpqxx version needs at least C++17.

This is because of jtv/libpqxx@d05f105f63cb2d6649e6c40116cd91ba7b3a9fe8 — libpqxx used to set C++ version itself, but no longer doesn't. So I added `-std=c++17` to CXXFLAGS. Now Darwin checks pass.

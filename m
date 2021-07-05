From: "cburstedde" <cburstedde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Mon, 05 Jul 2021 13:49:07 +0000
Message-ID: <128856.c874128619@nixpkgs.nixlore.dev>
In-Reply-To: <128856@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#issuecomment-874128619
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `petsc` fails on `aarch64-linux`. Can you please take a look if the build failure the is fixable. If not please just disable it on `aarch64-linux`.

I have a pending PR on p4est to work around the aarch64 build issue. In the meantime, disabling p4est support on aarch64.

Since you know about openmpi on aarch64: is there anything special required to `make check -j` when the Makefile calls `mpiexec -n 2` on a bunch of mpi executables just built? On linux I must use -j1 to prevent the bot from running out of runners (on my machine it works ok). On aarch64 even with -j1 all tests fail (don't start up properly).

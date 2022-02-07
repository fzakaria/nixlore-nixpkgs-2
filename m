From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scalapack: 2.1.0 -> 2.2.0
Date: Mon, 07 Feb 2022 11:58:17 +0000
Message-ID: <158051.c1031387635@nixpkgs.nixlore.dev>
In-Reply-To: <158051@nixpkgs.nixlore.dev>
References: <158051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158051#issuecomment-1031387635
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the ILP64 interface also require MPI to be built with 8 byte integers? Or does it work with standard 4-byter integer MPI? I didn't understand the upstream changes completely.

The MPI interface usually has a fixed definition with 4 byte integers (there might be an Intel version with 8 byte). Thus, changing BLAS to ILP64 does not affect the MPI Fortran interface. If you build scalapack from this PR with ILP64 support it will pass the tests with an unmodified MPI.

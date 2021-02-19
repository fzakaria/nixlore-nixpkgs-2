From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Fri, 19 Feb 2021 04:50:58 +0000
Message-ID: <112928.c781816410@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-781816410
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I read the code correctly, that should not be possible. The gcov parser just feeds a call count to each branches/edges.
This is fed in the `gcc/mcf.c` to adjust the weight of each edge of the call graph.

Beside throwing the call graph out of whack I don't believe this could create incorrect programs.

But I'm not a gcc developer, so take that with a grain of salt.

From: "szhorvat" <szhorvat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: 0.9.10 -> 0.10.2
Date: Tue, 20 Sep 2022 16:25:33 +0000
Message-ID: <189882.c1252599198@nixpkgs.nixlore.dev>
In-Reply-To: <189882@nixpkgs.nixlore.dev>
References: <189882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189882#issuecomment-1252599198
X-GitHub-Login: szhorvat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

igraph developer here.

Some more changes that should be made:

 - remove the `suitesparse` dependency (no longer needed)
 - remove `"-DIGRAPH_USE_INTERNAL_CXSPARSE=OFF"`
 - remove the patch for `tests/CMakeLists.txt`; the tests that this patch disables are no longer included

Note that python-igraph 0.10 requires igraph 0.10, and can't be linked to igraph 0.9. Either update both `igraph` and `python-igraph` to 0.10 at the same time, or configure python-igraph to use its bundled version of igraph.

More info at https://github.com/igraph/igraph/issues/2134#issuecomment-1220427403

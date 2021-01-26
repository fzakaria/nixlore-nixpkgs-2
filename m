From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use mpi attribute consistently to provide a default MPI implementation
Date: Tue, 26 Jan 2021 18:44:45 +0000
Message-ID: <108983.c767749027@nixpkgs.nixlore.dev>
In-Reply-To: <108983@nixpkgs.nixlore.dev>
References: <108983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108983#issuecomment-767749027
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hmenke OK, I think I see what you mean. I checked the diffs from this PR. i can not see that MPi was enabled by default before (at least not that i can see in nixpgks).  The boost input parameter was set to `mpi ? null` and not overridden (at least not that I could find). 
if one needs a boost build with MPI, it may be a good idea to define a separate attribute: `boost-mpi = boost.override { useMpi = true;}`. This could be an (upstream) solution the problem.

Btw.: the potential breakage is documented in the release notes, where it is noted that `useMpi` needs to be used as an override parameter instead of `mpi = openmpi` to activate MPI for specific packages.

Can you please open an issue and also describe for which package this problem occurs.

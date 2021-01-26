From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use mpi attribute consistently to provide a default MPI implementation
Date: Tue, 26 Jan 2021 14:26:57 +0000
Message-ID: <108983.c767576506@nixpkgs.nixlore.dev>
In-Reply-To: <108983@nixpkgs.nixlore.dev>
References: <108983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108983#issuecomment-767576506
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hmenke This PR was merged into master, so it should not affect nixpkgs-20.09 (note that doing the override in 20.09 will lead to weird results since  the `mpi` attribute is not consistently used there yet.). The rebuild on master should not be problem, since Hydra does it for you. If you choose override `mpi` with `mpich` then of course you need to rebuild these packages yourself. Most likely not all packages will build smoothly with `mpich` but at least now it is possible to easily replace the default (`openmpi`) implementation.

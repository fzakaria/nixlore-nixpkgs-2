From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Fri, 02 Jul 2021 10:45:57 +0000
Message-ID: <128856.c872904661@nixpkgs.nixlore.dev>
In-Reply-To: <128856@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#issuecomment-872904661
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One question I have: When petsc configures with p4est, it assumes an mpi build.
This breaks when both petsc and p4est are intended to be built without mpi.  We
should at this point have a namespace-clean MPI replacement in p4est, which
might make this possible without too much to change in petsc.

@cburstedde You could change the `assert` to make sure that `p4est` and `petsc` both have idential `mpiSupport` flags. That would solve the problem?

From: "cburstedde" <cburstedde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Fri, 02 Jul 2021 11:55:07 +0000
Message-ID: <128856.c872941653@nixpkgs.nixlore.dev>
In-Reply-To: <128856@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#issuecomment-872941653
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One question I have: When petsc configures with p4est, it assumes an mpi build.
> This breaks when both petsc and p4est are intended to be built without mpi.  We
> should at this point have a namespace-clean MPI replacement in p4est, which
> might make this possible without too much to change in petsc.
> 
> @cburstedde You could change the `assert` to make sure that `p4est` and `petsc` both have idential `mpiSupport` flags. That would solve the problem?

The build already guarantees that petsc and p4est have the same mpi status
whenever p4est is active.  The assertion, otoh, points to issues outside nix.

Afaict, the root cause of the issue is petsc configure requesting with-mpi=1
whenever with-p4est is activated.  This is precisely the situation I'm
asserting -- I'd propose to leave it at that until this case is resolved with
future versions of the software packages.

From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Sun, 06 Feb 2022 15:54:53 +0000
Message-ID: <155851.c1030860393@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1030860393
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added fixing of circular dependencies by building derivations with conflicting packages removed from the dependency tree and instead with their combined systems and asds.

For example:

(`dbi/test` has circular dependencies with `dbi-test`, `dbd-mysql`, `dbd-postgres` and `dbd-sqlite3`)
(`crane` depends on `dbi`)

```
nix-repl> sbclPackages.crane
«derivation /nix/store/063lcqwbizzj5fnsk6qx8j2m8cw98qs1-crane-20160208-git.drv»

nix-repl> builtins.elemAt sbclPackages.crane.lispLibs 4
«derivation /nix/store/gar9fya74pqfp112mj8l7i70wfbhk79d-dbi-20211020-git.drv»

nix-repl> sbclPackages.dbi
«derivation /nix/store/gar9fya74pqfp112mj8l7i70wfbhk79d-dbi-20211020-git.drv»

nix-repl> sbclPackages.dbi.systems
[ "dbi" ]

nix-repl> sbclPackages.dbi_slash_test
«derivation /nix/store/l4paxq4vl61lrbpvwbk9qkyqabp4zdmi-dbi-20211020-git.drv»

nix-repl> sbclPackages.dbi_slash_test.systems
[ "dbi" "dbi/test" "dbi-test" "dbd-sqlite3" "dbd-postgres" "dbd-mysql" ]

nix-repl> crane-and-dbi-test = sbclWithPackages (ps: [ sbclPackages.dbi_slash_test sbclPackages.crane ])
«derivation /nix/store/jf46jj8ny0bma71x67c4bc0asp0zfi4w-sbcl-with-packages.drv»

nix-repl> crane-and-dbi-test.lispLibs
[ «derivation /nix/store/l4paxq4vl61lrbpvwbk9qkyqabp4zdmi-dbi-20211020-git.drv» «derivation /nix/store/qxxqf5wc1s4brsjbvp0jwnwsz0fjnllc-crane-20160208-git.drv» ]

nix-repl> crane = builtins.elemAt crane-and-dbi-test.lispLibs 1
«derivation /nix/store/fd3xx045kja69kb68bdnfgg7g84ch4z1-crane-20160208-git.drv»

nix-repl> builtins.elemAt crane.lispLibs 4
«derivation /nix/store/l4paxq4vl61lrbpvwbk9qkyqabp4zdmi-dbi-20211020-git.drv»
# Same as sbclPackages.dbi_slash_test
```

As far as I could figure out there are only 58 such circular dependencies in QL. These are systems like `foo/test` or `foo/docs`, except for `hu.dwim.util/{authorization,finite-state-machine,flexml,production,soap,standard-process,temporary-files,threads,worker-group}` and `hu.dwim.def/namespace`.

I am working with limited data, though, because systems.txt doesn't capture the fact that something depends on a slashy system.

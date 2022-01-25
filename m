From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Tue, 25 Jan 2022 22:33:04 +0000
Message-ID: <155851.c1021672166@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1021672166
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I've been adding stuff on my `slashy` branch:
1, Enabled importing of slashy systems
2. In the generator - When a slashy system depends explicitly on its parent system, move that dependency from `lispLibs` to `systems` - this way they can be built in isolation
3. In the lisp-wrapper-builder - Detected the case when multiple packages in the dependency tree provide the same asd file, and error out on that
4. Attempted to recover from 3. by merging into one parent system

Currently thinking about how to fix the problems:
1. QL systems.txt doesnt include the fact that a system depends on a slashy system. E.g nyxt depends on iolib/os. (which is for now the only practical example I encountered  when 
 building the whole `lispPackages`). These dependencies can be seen with asdf:find-system, though. Hmm I'm feeling the circular dependencies coming with that.

2. Is there a clean way to rewrite a dependency on the parent system that is somewhere deep in the dependency tree when wanting to add a slashy system in a lisp wrapper? 

These last are probably way out there. But eventually I'd like to fix them.

I can build `cl-postgres_slash_tests`, `cxml_slash_test`, `xpath_slash_test` now
But still not  `s-sql_slash_tests` and `simple-date_slash_postgres-glue`

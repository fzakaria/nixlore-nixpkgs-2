From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Sat, 29 Jan 2022 20:53:04 +0000
Message-ID: <155851.c1024984253@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1024984253
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did the same for `sbclPackages` - this works well and makes `simple-date_slash_postgres-glue` build. But doesn't work when "merging" introduces a circular dependency. This prevents `s-sql_slash_tests` from building because `s-sql/tests`, which depends on `postmodern`, gets merged into `s-sql` while `postmodern` depends on `s-sql`. Currently trying to figure that out.

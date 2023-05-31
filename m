From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.sourceSubdirs: init
Date: Wed, 31 May 2023 17:12:33 +0000
Message-ID: <234297.c1570608365@nixpkgs.nixlore.dev>
In-Reply-To: <234297@nixpkgs.nixlore.dev>
References: <234297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234297#issuecomment-1570608365
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais Thanks for the feedback!

On one hand, the `lib.fileset` functions should be able to fully replace `lib.sources`, but safer and with better composition! So the idea would be to instead write a `lib.fileset.clean`, and use that instead of `lib.sources.cleanSource`. I haven't pushed such a function to the PR yet, limiting it to just the core functionality for now, but it can very much be implemented and I should do that at some point.

However you also made be realize that it is very much possible to convert `lib.sources`-produced values to be used in `lib.fileset` (not the other way around though!), which I now implemented, including better error messages when appropriate.

Could you give the same code another try with the updated PR?

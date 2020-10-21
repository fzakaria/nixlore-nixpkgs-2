From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add listFilesRecursive function to filesystem
Date: Wed, 21 Oct 2020 07:00:35 +0000
Message-ID: <101096.c713354965@nixpkgs.nixlore.dev>
In-Reply-To: <101096@nixpkgs.nixlore.dev>
References: <101096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101096#issuecomment-713354965
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't like the `listFilesRecursive`, which is not very grammatically correct. Maybe `listTree` or something like that?

It's also not clear that the API is very good. E.g. it takes a single `dir` argument, but maybe we'd want to add other arguments in the future (like a filter argument to stop descent into certain directories), which the current interface precludes. So we're sure to end up with a gazillion variants of this function.

BTW we're currently adding `lib` functions in a fairly ad hoc way, with no naming or API conventions. Maybe we can take [some inspiration](https://rust-lang.github.io/api-guidelines/about.html) from Rust. (They probably also don't add standard library functions after one day of review. Everything we add here is technical debt that we need to support forever.)

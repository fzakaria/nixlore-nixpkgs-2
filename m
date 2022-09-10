From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Tree-sitter: rewrite update script partially in python
Date: Sat, 10 Sep 2022 13:18:05 +0000
Message-ID: <190083.c1242726865@nixpkgs.nixlore.dev>
In-Reply-To: <190083@nixpkgs.nixlore.dev>
References: <190083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190083#issuecomment-1242726865
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the first step I wanted to keep the semantics the same and only get rid of the bash array code & duplication.

IMO the current change does NOT simplify things but adding more complexity. Especially the cross-language json passing in `fetchImpl`, multi-interpreter `forEachParallel` and actually-two-lines-of-python `atomically-write`.

I'd rather keep the bash script as-is, or have a mature-and-complete python or whatever script rewrite. Mixing three languages for an update script is surely a bad idea. 

> Sure it could be moved all the way, thought I’m not really sure using `threading` in python is a good idea. `xe` handles this pretty well, and e.g. also does stuff like forwarding SIGINT correctly.

You are worrying about the signal issue because you are doing multi-processing in bash. If everything is done in one process (eg, one python script without spawning), SIGINT simply stops it and nothing weird would happen.

BTW: The style config [pkgs/development/tools/parsing/tree-sitter/mypy.ini](https://github.com/NixOS/nixpkgs/pull/190083/files#diff-7225638ac7db2fab0adabb3f558c29beeb0037aedfbeed0924d520989a217e43) should not be included in tree.

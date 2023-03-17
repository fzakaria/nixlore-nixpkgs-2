From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] lib.sources.predicateFilter: init
Date: Fri, 17 Mar 2023 17:30:40 +0000
Message-ID: <221361.c1474176050@nixpkgs.nixlore.dev>
In-Reply-To: <221361@nixpkgs.nixlore.dev>
References: <221361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221361#issuecomment-1474176050
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But also note that I don't think this interface needs to be directly exposed to the user in most cases (maybe all?),
>
> It is though.

Yeah, I guess I shouldn't have implied that it will be exposed. So far I am convinced that we don't actually need to expose it. However, you got me thinking..

> Path values are the most useful representation, so if any compromises would need to be made, let's make them in favor of path values.

Are you sure that in this case they actually are? They do have disadvantages compared to subpaths if you want to use them for source filtering:
1. Moving the `.nix` file around that does the source filtering requires updating all the absolute path expressions within it. Subpath strings wouldn't have to be updated.
2. You practically can't use path values for filtering non-local repository sources, e.g. something from NIX_PATH, or if we wanted the same interface to filter fetched sources.
3. It's easy to accidentally import paths into the store _while_ you're trying to filter them out, e.g. `path: type: hasSuffix ".nix" path` would import `path` into the store!

> This should be replaced by a new primop, e.g. `builtins.filterTree` which is at least a `(Path -> String -> Bool) -> Path -> Path`.
> Doesn't Eelco's proof of concept change `path` to behave like that?

If I get what you mean, no it doesn't. All the filtering functions (also TIL there's a new one in lazy trees, [`builtins.filterPath`](https://github.com/NixOS/nix/pull/6530/files#diff-b8938c7ad7cbe705186be461a1d5e69e380d3c77143f8d06c95cdc4ed31f087a)!) use paths in strings, see expanded details:
```
$ nix run github:edolstra/nix/cdb946e9f07766d54b40e4380e7706f77eddea61 -- repl
warning: future versions of Nix will require using `--file` to load a file
Welcome to Nix 2.15.0pre20230313_cdb946e. Type :? for help.

nix-repl> filter = path: type: builtins.trace "${builtins.typeOf path}: ${toString path}" true

nix-repl> builtins.path { path = ./.; inherit filter; }
trace: string: /home/tweagysil/src/nixpkgs/.editorconfig
trace: string: /home/tweagysil/src/nixpkgs/.git
trace: string: /home/tweagysil/src/nixpkgs/.git/COMMIT_EDITMSG
[...]

nix-repl> "${builtins.filterPath { path = ./.; inherit filter; }}"
trace: string: /
trace: string: /.editorconfig
trace: string: /.git
trace: string: /.git-blame-ignore-revs
[...]

nix-repl> builtins.path { path = builtins.fetchTree { type = "git"; url = ./.; }; inherit filter; }
warning: Git tree '/home/tweagysil/src/nixpkgs' is dirty
trace: string: /.editorconfig
trace: string: /.git-blame-ignore-revs
trace: string: /.gitattributes
[...]

nix-repl> "${builtins.filterPath { path = builtins.fetchTree { type = "git"; url = ./.; }; inherit filter; }}"
warning: Git tree '/home/tweagysil/src/nixpkgs' is dirty
trace: string: /
trace: string: /.editorconfig
trace: string: /.git-blame-ignore-revs
trace: string: /.gitattributes
[...]
```
>> ```nix
>> filter (path: type: path != ./src/README.md) ./src
>> ```
>>
>>This doesn't actually work btw, you'd need toString
>
> Works just fine when `path` is a path value, as the name suggests. No `toString` required.

At least that's not what any of the current filtering functions do, none of them work if you just try to do `path != ./src/README.md`, because they are based on absolute paths in strings, not paths. But yes, if that `filter` function is a new API, then it can be made to work that way.

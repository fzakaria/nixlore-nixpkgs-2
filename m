From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.path.append: init
Date: Wed, 18 Jan 2023 15:31:26 +0000
Message-ID: <208887.rc1073694225@nixpkgs.nixlore.dev>
In-Reply-To: <208887.patch.eac2538707ee@nixpkgs.nixlore.dev>
References: <208887@nixpkgs.nixlore.dev> <208887.patch.eac2538707ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208887#discussion_r1073694225
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -94,6 +95,48 @@ let
> [...]
> +      append /foo "/bar"
> +      => <error>
> +      append /foo "../bar"
> +      => <error>
> +  */
> +  append = base: subpath:
> +    assert assertMsg (isPath base) ''
> +      lib.path.append: The first argument is of type ${builtins.typeOf base}, but a path was expected'';

I'm putting `''` at the end of the string here and not on a newline because we don't want to print an extra newline (`throw` adds one). Apparently it doesn't matter though, because `throw` removes all trailing newlines anyways:

```
nix-repl> throw "hello\n\n\n\n\n"
error: hello

nix-repl>
```

I don't want to rely on that because it's undocumented and perhaps a bug. While I'm at it, there's a bug where `throw ""` doesn't print the red `error:` prefix:

```
nix-repl> throw ""                


nix-repl>
```

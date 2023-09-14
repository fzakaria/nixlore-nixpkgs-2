From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] `lib.fileset.union`, `lib.fileset.unions`: init
Date: Thu, 14 Sep 2023 11:04:02 +0000
Message-ID: <255025.rc1325782567@nixpkgs.nixlore.dev>
In-Reply-To: <255025.rc1325755369@nixpkgs.nixlore.dev>
References: <255025@nixpkgs.nixlore.dev> <255025.rc1325755369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255025#discussion_r1325782567
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -123,9 +172,113 @@ The only way to change which files get added to the store is by changing the `fi
> [...]
> +    let
> +      # We cannot rename matched attribute arguments, so let's work around it with an extra `let in` statement
> +      maybeFilesets = filesets;
> +    in
> +    let
> +      # Annotate the elements with context, used by _coerceMany for better errors
> +      annotated = imap0 (i: el: {
> +        context = "element ${toString i} of the argument";

```suggestion
        context = "element ${toString i} of the argument to `fileset.unions`";
```

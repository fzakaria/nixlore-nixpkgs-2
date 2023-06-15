From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 15 Jun 2023 01:28:44 +0000
Message-ID: <222981.rc1230319593@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1230319593
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset.nix b/lib/fileset.nix
> @@ -0,0 +1,993 @@
> [...]
> +        # FIXME: Generally we shouldn't use toString on paths, though it might be correct
> +        # here since we're trying to mimic the impure behavior of `builtins.filterPath`
> +        if ! filter (toString focusPath) type then
> +          null
> +        else if type == "directory" then
> +          mapAttrs
> +            (name: recurse (append focusPath name))
> +            (readDir focusPath)

```suggestion
      recurse = path: type:
        # FIXME: Generally we shouldn't use toString on paths, though it might be correct
        # here since we're trying to mimic the impure behavior of `builtins.filterPath`
        if ! filter (toString path) type then
          null
        else if type == "directory" then
          mapAttrs
            (name: recurse (append path name))
            (readDir path)
```

Nothing specific here about the path, no?

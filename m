From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation error blocking nixos-unstable
Date: Sun, 31 Oct 2021 10:26:04 +0000
Message-ID: <143937.c955673643@nixpkgs.nixlore.dev>
In-Reply-To: <143937@nixpkgs.nixlore.dev>
References: <143937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143937#issuecomment-955673643
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linked hydra logs include this:

```
error: value is a function while a set was expected

       at /nix/store/apli94zyi7haaygpj3xdy0qaiw7zx35x-source/lib/attrsets.nix:381:46:

          380|   */
          381|   zipAttrsWith = f: sets: zipAttrsWithNames (concatMap attrNames sets) f sets;
             |                                              ^
          382|   /* Like `zipAttrsWith' with `(name: values: values)' as the function.
```

It's somewhere in the middle of the log, so it is easily overlooked. Is there a way to run the job with the equivalent of `--show-trace` to see where the error comes from?

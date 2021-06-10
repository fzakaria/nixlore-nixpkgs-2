From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Thu, 10 Jun 2021 20:52:38 +0000
Message-ID: <113661.rc649524392@nixpkgs.nixlore.dev>
In-Reply-To: <113661.rc649410381@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.rc649410381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r649524392
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/switchs.nix b/lib/switchs.nix
> @@ -0,0 +1,75 @@
> [...]
> +       ```
> +       where a complex-clause is either a simple-clause
> +       or has the form { cases = [ p1 .. pn ]; out = r; }
> +       in which case the first branch such as all `pi x` are true
> +
> +       if the variables p are not functions,
> +       they are converted to a `equal p`
> +       if `out` is missing then `default-out` is taken

Does it? I thought removing this would make this code:

```nix
    switch-if (map (cl: { cond = combine cl var;
                          out = cl.out or default; }) clauses) default;
```

become:

```nix
    switch-if (map (cl: cl // { cond = combine cl var; }) clauses) default;
```

But if you actually use this, never mind.

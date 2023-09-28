From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Thu, 28 Sep 2023 00:47:04 +0000
Message-ID: <256417.rc1339383718@nixpkgs.nixlore.dev>
In-Reply-To: <256417.rc1339097217@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.rc1339097217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1339383718
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -278,4 +281,115 @@ If a directory does not recursively contain any file, it is omitted from the sto
> [...]
> +      trace: /home/user/src/myProject
> +      trace: - Makefile (regular)
> +      trace: - src (all files in directory)
> +      trace: - tests
> +      trace:   - run.sh (regular)
> +      null
> +  */
> +  trace =

The main use case for `traceVal` is when you have something like
```nix
toSource {
  root = ./.;
  fileset = unions [
    ./Makefile
    ./srcs
  ];
}
```

And you want to trace the `fileset` argument. To use trace here without duplication requires a new variable, which is a bit of a hassle:
```nix
toSource {
  root = ./.;
  fileset =
    let
      fileset = unions [
        ./Makefile
        ./srcs
      ];
    in
    trace {} fileset fileset;
}
```

Comparatively with `traceVal` it's almost a one-line change: 
```nix
toSource {
  root = ./.;
  fileset = traceVal {} (unions [
    ./Makefile
    ./srcs
  ]);
}
```

---

Furthermore, it's useful if you want to trace some intermediate file set like here:
```nix
intersect ./.
  (difference ../. (unions [
    (fileFilter (file: file.name == "default.nix") ./.)
    ./Makefile
  ])
```

Say you want to know what files are contained in the result of the file filter. Without `traceVal`:

```nix
intersect ./.
  (difference ../. (unions [
    (
      let
        result = fileFilter (file: file.name == "default.nix") ./.;
      in
      trace {} result result
    )
    ./Makefile
  ])
```

With `traceVal`:
```nix
intersect ./.
  (difference ../. (unions [
    (traceVal {} (fileFilter (file: file.name == "default.nix") ./.))
    ./Makefile
  ])
```

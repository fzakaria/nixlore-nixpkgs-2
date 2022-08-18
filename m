From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: inject xdg-open into wrappers as $PATH suffix
Date: Thu, 18 Aug 2022 17:14:15 +0000
Message-ID: <181171.rc949402411@nixpkgs.nixlore.dev>
In-Reply-To: <181171.patch.f26987b2b3c5@nixpkgs.nixlore.dev>
References: <181171@nixpkgs.nixlore.dev> <181171.patch.f26987b2b3c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181171#discussion_r949402411
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -871,12 +871,17 @@ Constructs a wrapper for a program with various possible arguments. It is define
> [...]
>  # (via string replacements or in `configurePhase`).
> -makeWrapper $out/bin/foo $wrapperfile --prefix PATH : ${lib.makeBinPath [ hello git ]}
> +makeWrapper $out/bin/foo $wrapperfile \
> +  --prefix PATH : ${lib.makeBinPath [ hello git ]} \
> +  --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
>  ```
>  
> +Packages may expect or require other utilities to be available at runtime. For this reason `makeWrapper` is often used to add packages to a `PATH` environmental variable local to a wrapper. A missing runtime dependency is frustrating, but equally frustrating is a dependency that should only be resolved at runtime but is hardcoded into the wrapper and cannot be overriden by the user. Please take this in to consideration and use the `--prefix` flag to make explicit changes to an env-var and `--suffix` to specify fallback values.

```suggestion
Packages may expect or require other utilities to be available at runtime.
`makeWrapper` can be used to add packages to a `PATH` environment variable local to a wrapper.

Use `--prefix` to explicitly set dependencies in `PATH`.

:::{note}
`--prefix` essentially hard-codes dependencies into the wrapper.
They cannot be overridden without rebuilding the package.
:::

If dependencies should be resolved at runtime, use `--suffix` to append fallback values to `PATH`.
```

From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Mon, 15 Aug 2022 14:21:52 +0000
Message-ID: <177272.rc945795495@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r945795495
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -164,6 +166,42 @@ There are several ways to tweak how Nix handles a package which has been marked
> [...]
> +
> +There are several ways to tweak how Nix handles a package which has some warnings.
> +
> +-   To temporarily allow ignore all warnings, you can use an environment variable for a single invocation of the nix tools:
> +
> +    ```ShellSession
> +    $ export NIXPKGS_IGNORE_WARNINGS=1
> +    ```

`export`ing a variable holds for the shell session. Either make a different example such as


```suggestion
-   To temporarily ignore all warnings, you can use an environment variable for a single invocation of Nix commands:

    ```ShellSession
    $ env NIXPKGS_IGNORE_WARNINGS=1 nix-shell -p hello
    ```
```

or reword

```suggestion
-   To temporarily ignore all warnings, you can use an environment variable for modifying Nix configuration:

    ```ShellSession
    $ export NIXPKGS_IGNORE_WARNINGS=1
    ```
```

In fact I prefer a more concise style. The manual is already massive, and reducing visual noise will help readers find what they need.


```suggestion
-   Temporarily ignore all warnings with an environment variable:

    ```ShellSession
    $ export NIXPKGS_IGNORE_WARNINGS=1
    ```
```

The other suggestions only aim for brevity.

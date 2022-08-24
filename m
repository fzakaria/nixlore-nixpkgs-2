From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: init at 0.0-2172-g238b6df6
Date: Wed, 24 Aug 2022 19:22:45 +0000
Message-ID: <186224.rc954212731@nixpkgs.nixlore.dev>
In-Reply-To: <186224.patch.5f90d90447d0@nixpkgs.nixlore.dev>
References: <186224@nixpkgs.nixlore.dev> <186224.patch.5f90d90447d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186224#discussion_r954212731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/verible/default.nix b/pkgs/development/tools/verible/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    # minimum of files that needs patching
> +    files=(
> +       bazel/build-version.py
> +       common/util/create_version_header.sh
> +       common/parser/move_yacc_stack_symbols.sh
> +       common/parser/record_syntax_error.sh
> +    )
> +    patchShebangs ''${files[@]}

```suggestion
    patchShebangs bazel/build-version.py \
      common/util/create_version_header.sh \
      common/parser/move_yacc_stack_symbols.sh \
      common/parser/record_syntax_error.sh
```

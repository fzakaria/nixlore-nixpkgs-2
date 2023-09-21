From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: 2023.8.3 -> 2023.9.0
Date: Thu, 21 Sep 2023 16:02:08 +0000
Message-ID: <256420.rc1333300786@nixpkgs.nixlore.dev>
In-Reply-To: <256420.patch.7c5f79e5a1f8@nixpkgs.nixlore.dev>
References: <256420@nixpkgs.nixlore.dev> <256420.patch.7c5f79e5a1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256420#discussion_r1333300786
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -128,6 +91,41 @@ buildNpmPackage' {
> [...]
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    pushd ${cargoRoot}
> +    export HOME=$(mktemp -d)
> +    export -f cargoCheckHook runHook _eval _callImplicitHook
> +    export cargoCheckType=release

This really shouldn't be necessary but without it we run
```
cargo test -j 8 -- --target x86_64-unknown-linux-gnu --frozen -- --test-threads=8 --skip=password::password::tests::test
```
and get `error: Unrecognized option: 'target'`.

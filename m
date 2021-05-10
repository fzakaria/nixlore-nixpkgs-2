From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ccache:_4.2.1_=E2=86=92_4.3?=
Date: Mon, 10 May 2021 22:08:54 +0000
Message-ID: <122492.rc629715051@nixpkgs.nixlore.dev>
In-Reply-To: <122492.patch.3bd456e4b40b@nixpkgs.nixlore.dev>
References: <122492@nixpkgs.nixlore.dev> <122492.patch.3bd456e4b40b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122492#discussion_r629715051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
> @@ -38,18 +37,21 @@ let ccache = stdenv.mkDerivation rec {
> [...]
> +    bashInteractive
> +  ] ++ lib.optional stdenv.isDarwin xcodebuild;
> +
>    checkPhase = ''
> -    export HOME=$(mktemp -d)
> -    ctest --output-on-failure ${lib.optionalString stdenv.isDarwin ''
> +    runHook preCheck
> +    HOME=$(mktemp -d) ctest --output-on-failure ${lib.optionalString stdenv.isDarwin ''

```suggestion
    export HOME=$(mktemp -d)
    ctest --output-on-failure ${lib.optionalString stdenv.isDarwin ''
```
just to be sure.

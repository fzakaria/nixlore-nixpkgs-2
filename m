From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Wed, 27 Sep 2023 13:38:14 +0000
Message-ID: <256417.rc1338627027@nixpkgs.nixlore.dev>
In-Reply-To: <256417.patch.5b4e53a30074@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.patch.5b4e53a30074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1338627027
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/tests.sh b/lib/fileset/tests.sh
> @@ -57,18 +57,35 @@ with lib.fileset;'
>  expectEqual() {
>      local actualExpr=$1
>      local expectedExpr=$2
> -    if ! actualResult=$(nix-instantiate --eval --strict --show-trace \
> +    if actualResult=$(nix-instantiate --eval --strict --show-trace 2>"$tmp"/actualStderr \
>          --expr "$prefixExpression ($actualExpr)"); then
> -        die "$actualExpr failed to evaluate, but it was expected to succeed"
> +        actualExitCode=$?

This value is set in both branches, why is it wrapped in a conditional?

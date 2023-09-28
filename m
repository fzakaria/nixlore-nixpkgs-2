From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Thu, 28 Sep 2023 00:33:03 +0000
Message-ID: <256417.rc1339376020@nixpkgs.nixlore.dev>
In-Reply-To: <256417.rc1338627027@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.rc1338627027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1339376020
X-GitHub-Login: infinisil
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

Bash hack because we have `set -e` here, meaning if we just do
```bash
some-potentially-failing-command
actualExitCode=$?
```

Then it would exit when the command fails. And if we do

```bash
some-potentially-failing-command || true
actualExitCode=$?
```

Then `actualExitCode` would always be 0

We basically have two options, either the `if` as here:
```bash
if some-potentially-failing-command; then
  # Or setting it to 0 would be the same
  actualExitCode=$?
else
  actualExitCode=$?
fi
```

Or to temporarily unset `set -e`:
```bash
set +e
some-potentially-failing-command
actualExitCode=$?
set -e
```

Both kind of suck, I don't have a preference :)

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 15 Dec 2022 15:35:21 +0000
Message-ID: <205190.rc1049790983@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1049473794@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1049473794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1049790983
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/prop.sh b/lib/path/tests/prop.sh
> @@ -0,0 +1,186 @@
> [...]
> +#
> +# This file depends on ./generate.awk for random generation
> +# and ./normalise.nix for applying the functions to the generated paths
> +set -euo pipefail
> +shopt -s inherit_errexit
> +
> +if test -z "${TEST_LIB:-}"; then
> +  TEST_LIB="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.."; pwd)"

I believe this comes from this arguably famous StackOverflow answer: https://stackoverflow.com/a/246128. I think the argument is that `realpath` is a separate binary that might not be available, whereas `cd and `pwd` are bash builtins.

But I agree that declaring paths relative to the script is better, I'll make that change

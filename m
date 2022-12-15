From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 15 Dec 2022 11:01:50 +0000
Message-ID: <205190.rc1049502928@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1049473794@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1049473794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1049502928
X-GitHub-Login: fricklerhandwerk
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

Also, why can't we more generally...?

```
this = "$(realpath "$(dirname "${BASH_SOURCE[0]}")")"
```
and then define the relevant files relative to this one? That would be much easier to read, and be closer to the Nix convention of using paths relative to the current file.

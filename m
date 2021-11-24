From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] build-support/rust: Fix sysroot for cross
Date: Wed, 24 Nov 2021 23:42:59 +0000
Message-ID: <145107.rc756483659@nixpkgs.nixlore.dev>
In-Reply-To: <145107.rc745084749@nixpkgs.nixlore.dev>
References: <145107@nixpkgs.nixlore.dev> <145107.rc745084749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145107#discussion_r756483659
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/sysroot/update-lockfile.sh b/pkgs/build-support/rust/sysroot/update-lockfile.sh
> @@ -0,0 +1,27 @@
> [...]
> +
> +set -eu pipefile
> +
> +HERE=$(readlink -e $(dirname "${BASH_SOURCE[0]}"))
> +NIXPKGS_ROOT="$HERE/../../../.."
> +
> +# https://unix.stackexchange.com/a/84980/390173
> +tempdir=$(mktemp -d 2>/dev/null || mktemp -d -t 'update-lockfile')

N.B. this was in the script before I moved it so I soon as well deal with later.

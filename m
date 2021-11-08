From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] build-support/rust: Fix sysroot for cross
Date: Mon, 08 Nov 2021 20:53:50 +0000
Message-ID: <145107.rc745084749@nixpkgs.nixlore.dev>
In-Reply-To: <145107.patch.c9c3de0131c5@nixpkgs.nixlore.dev>
References: <145107@nixpkgs.nixlore.dev> <145107.patch.c9c3de0131c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145107#discussion_r745084749
X-GitHub-Login: SuperSandro2000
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

Is this not using nix' coreutils? Maybe we need to add them to the packages for the shell?

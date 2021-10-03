From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreboot-toolchain: Introduce update script
Date: Sun, 03 Oct 2021 16:43:02 +0000
Message-ID: <140383.rc720854584@nixpkgs.nixlore.dev>
In-Reply-To: <140383.rc720847624@nixpkgs.nixlore.dev>
References: <140383@nixpkgs.nixlore.dev> <140383.rc720847624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140383#discussion_r720854584
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/update.sh b/pkgs/development/tools/misc/coreboot-toolchain/update.sh
> @@ -0,0 +1,33 @@
> [...]
> +cd "$(dirname "$0")/../.."
> +
> +nix-update coreboot $@
> +
> +src="$(nix-build --no-out-link -A coreboot.src)"
> +urls=$($src/util/crossgcc/buildgcc -u)
> +
> +echo '{ fetchurl }: [' > pkgs/coreboot/.files.nix.tmp

Why not just this?

```
srcfile="sources.nix"
echo '{ fetchurl }: [' > $srcfile
```

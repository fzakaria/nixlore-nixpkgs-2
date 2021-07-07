From: "andychu" <andychu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 07 Jul 2021 06:06:53 +0000
Message-ID: <127736.rc665068892@nixpkgs.nixlore.dev>
In-Reply-To: <127736.patch.3b32d74601b2@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.patch.3b32d74601b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r665068892
X-GitHub-Login: andychu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
> @@ -4,18 +4,20 @@ for i in $initialPath; do
> [...]
> +{
> +    echo "export SHELL=$shell"
> +    echo "initialPath=\"$initialPath\""
> +    echo "defaultNativeBuildInputs=\"$defaultNativeBuildInputs\""
> +    echo "defaultBuildInputs=\"$defaultBuildInputs\""
> +    echo "$preHook"
> +    cat "$setup"
> +} > "$out/setup"

This is a great change!  One of my pet peeves :)

The `>>` style is less readable and actually causes a ton of `open()` and `close()` syscalls

From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Mon, 28 Jun 2021 18:09:25 +0000
Message-ID: <128503.rc660010116@nixpkgs.nixlore.dev>
In-Reply-To: <128503.patch.c67f885fe4cf@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev> <128503.patch.c67f885fe4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#discussion_r660010116
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -61,13 +63,41 @@ makeWrapper() {
> [...]
> +                        # - *:/bin:*
> +                        # - *:/bin
> +                        echo "OLDIFS=\$IFS"
> +                        echo "value=${value@Q}"
> +                        echo "IFS=${separator@Q}"
> +                        echo "for v in \$value; do"
> +                        echo "  tmp="
> +                        echo "  for e in \$$varName; do"

You can do something like `[[ \$$varName == *$separator$v$separator* ]]` to figure out if the value is already present. You can remove the loop and be a lot faster.

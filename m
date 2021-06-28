From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Mon, 28 Jun 2021 18:25:15 +0000
Message-ID: <128503.rc660019998@nixpkgs.nixlore.dev>
In-Reply-To: <128503.patch.c67f885fe4cf@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev> <128503.patch.c67f885fe4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#discussion_r660019998
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -61,13 +63,41 @@ makeWrapper() {
> [...]
> +                        # As an example, adding /bin to a colon-separated environment variable would remove:
> +                        # - /bin:*
> +                        # - *:/bin:*
> +                        # - *:/bin
> +                        echo "OLDIFS=\$IFS"
> +                        echo "value=${value@Q}"
> +                        echo "IFS=${separator@Q}"
> +                        echo "for v in \$value; do"

Can't you unroll this loop at compile time? I.e. emit a line for each value, instead of looping at runtime.

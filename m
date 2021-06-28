From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Mon, 28 Jun 2021 18:02:25 +0000
Message-ID: <128503.rc660005729@nixpkgs.nixlore.dev>
In-Reply-To: <128503.patch.c67f885fe4cf@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev> <128503.patch.c67f885fe4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#discussion_r660005729
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -61,13 +63,41 @@ makeWrapper() {
> [...]
> +                    {
> +                        # This abomination removes all occurences of the value that is to be prepended/appended.
> +                        # We add (or re-add) the value later. This ensures it's always the last or first value.
> +                        # As an example, adding /bin to a colon-separated environment variable would remove:
> +                        # - /bin:*
> +                        # - *:/bin:*
> +                        # - *:/bin
> +                        echo "OLDIFS=\$IFS"

A style note: I recommend a here doc string, it will be a lot more readable.

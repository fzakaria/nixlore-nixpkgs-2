From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Tue, 29 Jun 2021 10:52:24 +0000
Message-ID: <128503.rc660502408@nixpkgs.nixlore.dev>
In-Reply-To: <128503.rc660019998@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev> <128503.rc660019998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#discussion_r660502408
X-GitHub-Login: talyz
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

I've added a commit that does this now, but I'm not sure if it's an improvement. It's probably a bit harder to read and the performance difference is small, at least if you append a realistic amount of items in the wrapper.

From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Tue, 29 Jun 2021 09:43:55 +0000
Message-ID: <128503.rc660454481@nixpkgs.nixlore.dev>
In-Reply-To: <128503.rc660010116@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev> <128503.rc660010116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#discussion_r660454481
X-GitHub-Login: talyz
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

Globs aren't flexible enough to express all possible variations that should be possible. See the discussion in the previous PR. Also, I don't think there's reason for concern over performance here - the current loop handles an artificially long list of items with three values to deduplicate in ~1ms on my machine.

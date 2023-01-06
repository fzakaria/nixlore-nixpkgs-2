From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware: init at 1.4.0
Date: Fri, 06 Jan 2023 18:24:16 +0000
Message-ID: <208685.rc1063675913@nixpkgs.nixlore.dev>
In-Reply-To: <208685.patch.7af47c9877dc@nixpkgs.nixlore.dev>
References: <208685@nixpkgs.nixlore.dev> <208685.patch.7af47c9877dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208685#discussion_r1063675913
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +        make --dry-run --print-data-base -f ${finalAttrs.src}/Makefile download \
> +          | egrep    '^[A-Z]+_(VER|URL|SUM|DIR) = ' \
> +          | sed 's_\([^ ]*\) = \(.*\)_\1 = "\2\";_' \
> +          | tr \( \{ \
> +          | tr \) \}
> +      ''
> +      # sha256 checksums were not added to upstream's Makefile until after the 1.4.0 release
> +      + lib.optionalString (finalAttrs.version == "1.4.0") ''

you're adding 1.4.0 so this conditional isn't necessary

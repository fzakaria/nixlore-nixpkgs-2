From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware: init at 1.4.0
Date: Mon, 09 Jan 2023 19:32:41 +0000
Message-ID: <208685.rc1065032202@nixpkgs.nixlore.dev>
In-Reply-To: <208685.rc1063675913@nixpkgs.nixlore.dev>
References: <208685@nixpkgs.nixlore.dev> <208685.rc1063675913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208685#discussion_r1065032202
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

the comment makes me think that the string is only needed for versions above 1.4.0

i think a better comment would be `remove after updating to 1.4.1`

also fixup the commits

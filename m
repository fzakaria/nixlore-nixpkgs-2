From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Displaylink 55beta evdi v1100
Date: Tue, 11 Jan 2022 22:35:40 +0000
Message-ID: <154647.rc782576988@nixpkgs.nixlore.dev>
In-Reply-To: <154647@nixpkgs.nixlore.dev>
References: <154647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154647#discussion_r782576988
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/evdi_fix_flags.diff b/pkgs/os-specific/linux/evdi/evdi_fix_flags.diff
> @@ -0,0 +1,13 @@
> [...]
> +--- a/Makefile
> ++++ b/Makefile
> +@@ -2,7 +2,7 @@
> + # Copyright (c) 2015 - 2020 DisplayLink (UK) Ltd.
> + #
> + 
> +-FLAGS=-Werror -Wextra -Wall -Wmissing-prototypes -Wstrict-prototypes -Wno-error=missing-field-initializers -Werror=sign-compare
> ++FLAGS=-Wextra -Wall -Wmissing-prototypes -Wstrict-prototypes -Wno-error=missing-field-initializers

Try to specify `-Wno-error` in `NIX_CFLAGS_COMPILE` instead. It's less invasive than a full patch.

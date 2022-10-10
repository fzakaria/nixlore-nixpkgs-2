From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libxcrypt: Remaining changes
Date: Mon, 10 Oct 2022 16:35:12 +0000
Message-ID: <195271.rc991471394@nixpkgs.nixlore.dev>
In-Reply-To: <195271.rc991317955@nixpkgs.nixlore.dev>
References: <195271@nixpkgs.nixlore.dev> <195271.rc991317955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195271#discussion_r991471394
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/supported-hashes.py b/nixos/modules/config/supported-hashes.py
> @@ -0,0 +1,60 @@
> [...]
> +    sys.exit(0)
> +
> +print(
> +    """
> +    WARNING: The following users are relying on password hashes that will
> +    be removed in NixOS 23.05. They should be renewed as soon as possible!""",
> +    file=sys.stderr,
> +)

We can harden the validation for `hashedPassword` using `strMatching`, but we don't have an equally good solution for mutable passwords.

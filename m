From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libxcrypt: Remaining changes
Date: Mon, 10 Oct 2022 14:02:06 +0000
Message-ID: <195271.rc991325201@nixpkgs.nixlore.dev>
In-Reply-To: <195271.rc991317955@nixpkgs.nixlore.dev>
References: <195271@nixpkgs.nixlore.dev> <195271.rc991317955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195271#discussion_r991325201
X-GitHub-Login: winterqt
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

I also thought this was a good idea, but realized it's an obvious bad idea when doing `nixos-rebuild boot` into e.g. 23.05 -- the system would just fail to boot with that message, which... I don't know if we want that. Maybe we do? Not sure.

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Implement a packages option for tmpfiles
Date: Thu, 16 Jul 2020 10:54:21 +0000
Message-ID: <93073.rc455700256@nixpkgs.nixlore.dev>
In-Reply-To: <93073.rc454327773@nixpkgs.nixlore.dev>
References: <93073@nixpkgs.nixlore.dev> <93073.rc454327773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93073#discussion_r455700256
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -749,6 +749,22 @@ in
> [...]
> +      description = ''
> +        List of packages containing <command>systemd-tmpfiles</command> rules.
> +
> +        All found files in
> +        <filename><replaceable>pkg</replaceable>/lib/tmpfiles.d</filename>
> +        will be included.
> +
> +        If a <filename>lib</filename> output is available, rules are searched there.

Can you change this to "If a lib output is available, rules are searched there and only there. If there is lib it will fall back to out and if that does not exist either, the default output will be used." for now?

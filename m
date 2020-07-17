From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Implement a packages option for tmpfiles
Date: Fri, 17 Jul 2020 18:38:43 +0000
Message-ID: <93073.rc456611740@nixpkgs.nixlore.dev>
In-Reply-To: <93073.patch.a44b2cdd3a85@nixpkgs.nixlore.dev>
References: <93073@nixpkgs.nixlore.dev> <93073.patch.a44b2cdd3a85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93073#discussion_r456611740
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -749,6 +749,22 @@ in
> [...]
> +      example = literalExample "[ pkgs.lvm2 ]";
> +      apply = map getLib;
> +      description = ''
> +        List of packages containing <command>systemd-tmpfiles</command> rules.
> +
> +        All found files in
> +        <filename><replaceable>pkg</replaceable>/lib/tmpfiles.d</filename>
> +        will be included.

I'd add "If none of these files can be found, this will return an error."

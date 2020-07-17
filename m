From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Implement a packages option for tmpfiles
Date: Fri, 17 Jul 2020 18:58:37 +0000
Message-ID: <93073.rc456620979@nixpkgs.nixlore.dev>
In-Reply-To: <93073.rc456611740@nixpkgs.nixlore.dev>
References: <93073@nixpkgs.nixlore.dev> <93073.rc456611740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93073#discussion_r456620979
X-GitHub-Login: ajs124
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

Hm, right now we actually check if this folder exist, not if any files are in there. Maybe we should change that check (in addition to documenting it).

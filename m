From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Implement a packages option for tmpfiles
Date: Tue, 14 Jul 2020 19:43:18 +0000
Message-ID: <93073.rc454600023@nixpkgs.nixlore.dev>
In-Reply-To: <93073.rc454327773@nixpkgs.nixlore.dev>
References: <93073@nixpkgs.nixlore.dev> <93073.rc454327773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93073#discussion_r454600023
X-GitHub-Login: ajs124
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

How about: "If a <filename>lib</filename> output is available, rules are searched there and only there. If there is <filename>lib</filename> it will fall back to <filename>out</filename> and if that does not exist either, the default output will be used."

Although this should maybe just be documented somewhere "generically". As in, explain `getOutput` in some part of the manual and reference if for options like this, because there are probably a bunch of them.

From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add `extraEntries` and `extraFiles` options
Date: Sat, 18 Dec 2021 14:28:29 +0000
Message-ID: <150408.rc771830915@nixpkgs.nixlore.dev>
In-Reply-To: <150408.patch.13903fef2de2@nixpkgs.nixlore.dev>
References: <150408@nixpkgs.nixlore.dev> <150408.patch.13903fef2de2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150408#discussion_r771830915
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -125,6 +141,74 @@ in {
> [...]
> +        <literal>systemd-boot</literal> orders the menu entries by the config file names,
> +        so if you want something to appear after all the NixOS entries,
> +        it should start with <filename>o</filename> or onwards.
> +      '';
> +    };
> +
> +    extraFiles = mkOption {
> +      type = types.attrsOf types.path;

might be a good idea to add a safety net against path traversals in the keys of this set (eg disallow `/` prefix and `..` infix)

From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Sun, 07 Jan 2024 22:50:03 +0000
Message-ID: <247256.rc1444087224@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1444085131@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1444085131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1444087224
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -90,89 +99,110 @@ in
> [...]
> -        description = lib.mdDoc "The location of the config files for xrdp.";
> +      extraConfDirCommands = mkOption {
> +        type = types.str;
> +        default = "";
> +        description = lib.mdDoc ''
> +          Extra commands to run on the default confDir derivation.
> +
> +          New files need to be also added to `confDirExposeFiles` to appear in /etc/xrdp.

Yes, this is what I meant: the description still cites this option as like it still exist.

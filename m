From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keyd: add support for multiple configuration in different files
Date: Thu, 13 Jul 2023 18:24:52 +0000
Message-ID: <243271.rc1262920167@nixpkgs.nixlore.dev>
In-Reply-To: <243271.rc1262795321@nixpkgs.nixlore.dev>
References: <243271@nixpkgs.nixlore.dev> <243271.rc1262795321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243271#discussion_r1262920167
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -35,24 +32,64 @@ in
> [...]
> +            {
> +              ids = ''
> +                [ids]
> +                ${concatStringsSep "\n" options.ids}
> +              '';
> +              passAsFile = [ "ids" ];
> +            } ''
> +            cat $idsPath <(echo) ${settingsFormat.generate "keyd-${name}.conf" options.settings} >$out

`ids` is not in `settings` because every file must start with this section and will not be valid without it. So I thought it would be a good idea to do it separately to show its importance.
I also had a hard time understanding what was going on at first, but basically it writes the `id` section to a intermediate file and then merge the result with the `init` configuration to the file.

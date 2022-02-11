From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] logrotate service enhancements
Date: Fri, 11 Feb 2022 11:40:58 +0000
Message-ID: <159187.rc804573926@nixpkgs.nixlore.dev>
In-Reply-To: <159187.patch.9917af7fe0e3@nixpkgs.nixlore.dev>
References: <159187@nixpkgs.nixlore.dev> <159187.patch.9917af7fe0e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159187#discussion_r804573926
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -1212,6 +1212,23 @@ in
> [...]
> +      "/var/log/btmp" = {
> +        frequency = mkDefault "monthly";
> +        keep = mkDefault 1;
> +        extraConfig = ''
> +          create 0660 root ${config.users.groups.utmp.name}
> +        '';
> +      };
> +      "/var/log/wtmp" = {

Same as above please

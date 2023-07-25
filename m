From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: init module
Date: Tue, 25 Jul 2023 05:11:20 +0000
Message-ID: <245184.rc1273005550@nixpkgs.nixlore.dev>
In-Reply-To: <245184.patch.41cd030665cf@nixpkgs.nixlore.dev>
References: <245184@nixpkgs.nixlore.dev> <245184.patch.41cd030665cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245184#discussion_r1273005550
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
> @@ -0,0 +1,113 @@
> [...]
> +      description = lib.mdDoc ''
> +        Whether to open the firewall for the port in {option}`services.audiobookshelf.port`.
> +      '';
> +    };
> +
> +    configDir = mkOption {
> +      type = types.str;
> +      default = "/etc/audiobookshelf";

`/etc/` is not considered mutable in nixos and programs are not expected to make changes there directly, if I remember correctly. Might be better to change this to `/var/lib/audiobookshelf/config`.

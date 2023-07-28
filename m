From: "wietsedv" <wietsedv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: init module
Date: Fri, 28 Jul 2023 09:22:21 +0000
Message-ID: <245184.rc1277319763@nixpkgs.nixlore.dev>
In-Reply-To: <245184.rc1273005550@nixpkgs.nixlore.dev>
References: <245184@nixpkgs.nixlore.dev> <245184.rc1273005550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245184#discussion_r1277319763
X-GitHub-Login: wietsedv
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

I agree that the config directory should be `/var/lib/audiobookshelf/config`, but see my other comment about the option of doing this implicitly through `dataDir` instead of explicitly.

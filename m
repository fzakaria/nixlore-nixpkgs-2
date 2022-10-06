From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 06 Oct 2022 11:04:23 +0000
Message-ID: <192285.rc988895062@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc988456586@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc988456586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r988895062
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,615 @@
> [...]
> +    };
> +
> +
> +    systemd.services.akkoma = {
> +      confinement = {
> +        enable = true;
> +        packages = with pkgs; [ gnused imagemagick ffmpeg exiftool ];
> +      };

Would it be sufficient to just disable it by default?

Properly configuring confinement requires a deeper understanding of Akkoma and the module, and I am fine with maintaining a module that works well both with and without confinement.

The primary difference from a “vanilla” module are the addition of the `confinement.packages` list and conditional disabling of `serviceConfig.ProtectSystem`.

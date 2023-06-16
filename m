From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Fri, 16 Jun 2023 20:19:53 +0000
Message-ID: <222536.rc1232738617@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1232487581@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1232487581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1232738617
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1,222 +1,1235 @@
> [...]
> -          { ExecStart = "${pkgs.hostapd}/bin/hostapd ${configFile}";
> -            Restart = "always";
> -          };
> +      # Create merged configuration and acl files for each radio (and their bsses) prior to starting
> +      preStart = concatStringsSep "\n" (mapAttrsToList makeRadioRuntimeFiles cfg.radios);
> +
> +      serviceConfig = {
> +        ExecStart = "${pkgs.hostapd}/bin/hostapd ${concatStringsSep " " runtimeConfigFiles}";

Certainly good to have, will add.

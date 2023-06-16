From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Fri, 16 Jun 2023 15:45:13 +0000
Message-ID: <222536.rc1232419465@nixpkgs.nixlore.dev>
In-Reply-To: <222536.patch.1fa9f03eecdb@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.patch.1fa9f03eecdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1232419465
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1,222 +1,1235 @@
> [...]
> +                  utf8Ssid = mkOption {
> +                    default = true;
> +                    type = types.bool;
> +                    description = mdDoc "Whether the SSID is to be interpreted using UTF-8 encoding.";
> +                  };
> +
> +                  ssid = mkOption {
> +                    default = config.system.nixos.distroId;

Does it still make sense to set the same default SSID (or, any SSID at all) for every AP now that we can have more than one? Would be nice to keep this if there's only one defined but I don't think that is possible to do because of infinite recursion.

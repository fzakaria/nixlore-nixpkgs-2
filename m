From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd-dispatcher: init at 2.2.4
Date: Thu, 16 Feb 2023 17:31:32 +0000
Message-ID: <216618.rc1108808942@nixpkgs.nixlore.dev>
In-Reply-To: <216618.patch.f412a37e3557@nixpkgs.nixlore.dev>
References: <216618@nixpkgs.nixlore.dev> <216618.patch.f412a37e3557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216618#discussion_r1108808942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkd-dispatcher.nix b/nixos/modules/services/networking/networkd-dispatcher.nix
> @@ -0,0 +1,27 @@
> [...]
> +let
> +  cfg = config.services.networkd-dispatcher;
> +in {
> +  options = {
> +    services.networkd-dispatcher = {
> +      enable = mkEnableOption (mdDoc ''
> +        Networkd-dispatcher service for systemd-networkd connection status
> +        change. See [https://gitlab.com/craftyguy/networkd-dispatcher](upstream instructions)

We should at least add some generic option where to write the settings. Note: nixos has no /usr/, so using your example as is will not work.

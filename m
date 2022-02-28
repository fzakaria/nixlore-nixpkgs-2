From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Mycroft
Date: Mon, 28 Feb 2022 22:21:30 +0000
Message-ID: <161596.rc816295551@nixpkgs.nixlore.dev>
In-Reply-To: <161596.rc816289999@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev> <161596.rc816289999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596#discussion_r816295551
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/mycroft.nix b/nixos/modules/services/home-automation/mycroft.nix
> @@ -0,0 +1,105 @@
> [...]
> +  options.services.mycroft = {
> +    enable = mkEnableOption "Mycroft, the private and open voice assistant";
> +  };
> +
> +  config = mkIf cfg.enable {
> +    users.users.mycroft = {
> +      group = "mycroft";
> +      home = "/var/lib/mycroft";

Looks like this is controlled by the `data_dir` option.

https://github.com/MycroftAI/mycroft-core/blob/1ae6900b26e8efb4c014b04cd26572adf10b07b2/mycroft/configuration/mycroft.conf#L93

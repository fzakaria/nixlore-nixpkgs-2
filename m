From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Mycroft
Date: Tue, 01 Mar 2022 21:54:40 +0000
Message-ID: <161596.rc817172920@nixpkgs.nixlore.dev>
In-Reply-To: <161596.rc817143472@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev> <161596.rc817143472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596#discussion_r817172920
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/mycroft.nix b/nixos/modules/services/home-automation/mycroft.nix
> @@ -0,0 +1,105 @@
> [...]
> +{
> +  meta.maintainers = teams.mycroft.members;
> +
> +  options.services.mycroft = {
> +    enable = mkEnableOption "Mycroft, the private and open voice assistant";
> +  };
> +
> +  config = mkIf cfg.enable {

I think it's better to make `settings` a freeform type and add an option with a default value there.

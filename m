From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Fri, 21 Apr 2023 12:59:29 +0000
Message-ID: <160346.rc1173739049@nixpkgs.nixlore.dev>
In-Reply-To: <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r1173739049
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -64,6 +65,20 @@ let
> [...]
> +    name = "home-assistant-custom-lovelace-modules";
> +    paths = cfg.customLovelaceModules;
> +  };
> +
> +  # Create parts of the lovelace config that reference lovelave modules as resources
> +  customLovelaceModulesResources = {
> +    lovelace.resources = map (card: {
> +      url = "/local/nixos-lovelace-modules/${card.pname}.js?${card.version}";

Not sure about the stability of the filename here. At least there should be a variable to override that assumption?

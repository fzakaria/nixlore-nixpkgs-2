From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Tue, 07 Nov 2023 19:32:51 +0000
Message-ID: <160346.rc1385457682@nixpkgs.nixlore.dev>
In-Reply-To: <160346.rc1173739049@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.rc1173739049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r1385457682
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

Has been addressed. Defaults to `${card.pname}.js`, but can be overridden by setting `passthru.entrypoint`.

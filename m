From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Sun, 20 Feb 2022 17:37:01 +0000
Message-ID: <160346.rc810659571@nixpkgs.nixlore.dev>
In-Reply-To: <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r810659571
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -61,6 +62,26 @@ let
> [...]
>      extraPackages = ps: (oldArgs.extraPackages ps) ++ (cfg.extraPackages ps);
>    }));
> +
> +  # Create a directory that holds all custom components
> +  customComponentsDir = pkgs.buildEnv {
> +    name = "home-assistant-custom-components";
> +    paths = cfg.customComponents;
> +  };

(This was a problem with my previous implementation, the custom components dir needed to be its own derivation :+1: )

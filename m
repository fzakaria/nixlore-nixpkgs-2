From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: unbreak mixed Pulse/Pipewire setups
Date: Tue, 22 Mar 2022 08:29:03 +0000
Message-ID: <165231.rc831890323@nixpkgs.nixlore.dev>
In-Reply-To: <165231.rc831889188@nixpkgs.nixlore.dev>
References: <165231@nixpkgs.nixlore.dev> <165231.rc831889188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165231#discussion_r831890323
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -39,6 +39,8 @@ let
>      pipewire = recursiveUpdate (if useSessionManager then defaults.pipewire else defaults.minimal) cfg.config.pipewire;
>      pipewire-pulse = recursiveUpdate defaults.pipewire-pulse cfg.config.pipewire-pulse;
>    };
> +
> +  usedForAudio = cfg.pulse.enable or cfg.alsa.enable or cfg.jack.enable;

Ugh. Tired. Syntax bad. Let me fix.

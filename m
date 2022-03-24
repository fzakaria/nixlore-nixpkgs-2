From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: unbreak mixed Pulse/Pipewire setups
Date: Thu, 24 Mar 2022 17:32:41 +0000
Message-ID: <165231.rc834562283@nixpkgs.nixlore.dev>
In-Reply-To: <165231.rc834560489@nixpkgs.nixlore.dev>
References: <165231@nixpkgs.nixlore.dev> <165231.rc834560489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165231#discussion_r834562283
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -33,6 +35,12 @@ in
>      ];
>  
>      environment.systemPackages = [ cfg.package ];
> +
> +    environment.etc."wireplumber/main.lua.d/80-nixos.lua".text = if !pwUsedForAudio then ''

Or better, use `mkIf` so that the file is not even created.

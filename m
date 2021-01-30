From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Sat, 30 Jan 2021 16:34:30 +0000
Message-ID: <110615.rc567273229@nixpkgs.nixlore.dev>
In-Reply-To: <110615.rc567220054@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.rc567220054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r567273229
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -46,32 +98,112 @@ in {
> [...]
> +        default = "${cfg.package}/bin/pipewire-media-session";
> +        example = literalExample ''"\$\{pipewire\}/bin/pipewire-media-session"'';
>          description = ''
>            Path to the pipewire session manager executable.
>          '';
>        };
> 
> -      sessionManagerArguments = mkOption {

I was thinking of adding an extraEtcFiles instead since that's the way to configure pipewire-media-session now. But for other session managers it makes sense to keep this around I guess.

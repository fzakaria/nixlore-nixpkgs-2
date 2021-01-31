From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Sun, 31 Jan 2021 01:42:19 +0000
Message-ID: <110615.rc567349535@nixpkgs.nixlore.dev>
In-Reply-To: <110615.rc567220054@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.rc567220054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r567349535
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

The problem is that depending on the session manager there can be an arbitrary number of config files and their names (nor syntax) aren't known ahead of time. The current solution allows specifying arbitrary files and if the `toSPAJSON` function is made public (just looking for the right place for it) it would allow specifying settings for `pipewire-media-session` mostly in this way, just like is done with pipewire.conf (except for having to manually call the fn). But a fancy config generation setup can be done separately too.

From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Wed, 12 Aug 2020 20:38:46 +0000
Message-ID: <93725.rc469531281@nixpkgs.nixlore.dev>
In-Reply-To: <93725.rc469390658@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.rc469390658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r469531281
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -25,17 +35,76 @@ in {
> [...]
>  
>  
>    ###### implementation
>    config = mkIf cfg.enable {
> -    environment.systemPackages = packages;
> +    environment.systemPackages = [ pkgs.pipewire ]
> +                                 ++ lib.optional cfg.jack.enable jack-libs
> +                                 ++ lib.optional cfg.pulse.enable pulse-libs;

The problem is that then the programs use the hard-coded rpath values before `systemPackages`. This means they find the original libraries instead of the replacements.

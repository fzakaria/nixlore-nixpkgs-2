From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.15 -> 0.3.16
Date: Mon, 23 Nov 2020 15:47:32 +0000
Message-ID: <104553.rc528801189@nixpkgs.nixlore.dev>
In-Reply-To: <104553.rc528489393@nixpkgs.nixlore.dev>
References: <104553@nixpkgs.nixlore.dev> <104553.rc528489393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104553#discussion_r528801189
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -61,27 +57,26 @@ in {
> [...]
>  
>      environment.systemPackages = [ pkgs.pipewire ]
> -                                 ++ lib.optional cfg.jack.enable jack-libs
> -                                 ++ lib.optional cfg.pulse.enable pulse-libs;
> +                                 ++ lib.optional cfg.jack.enable jack-libs;
>  
> -    systemd.packages = [ pkgs.pipewire ];
> +    systemd.packages = [ pkgs.pipewire ] ++ lib.optional cfg.pulse.enable [ pkgs.pipewire.pulse ];

The suggested way let me format it in the exact same way as the previous line so that's nice too. Not sure why I didn't see that in the first place :sweat_smile:

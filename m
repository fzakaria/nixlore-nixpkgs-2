From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnupg: add pinentry to systemPackages
Date: Wed, 17 Jun 2020 03:22:01 +0000
Message-ID: <90214.rc441258150@nixpkgs.nixlore.dev>
In-Reply-To: <90214.rc439875615@nixpkgs.nixlore.dev>
References: <90214@nixpkgs.nixlore.dev> <90214.rc439875615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90214#discussion_r441258150
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -123,7 +123,7 @@ in
>  
>      services.dbus.packages = mkIf (cfg.agent.pinentryFlavor == "gnome3") [ pkgs.gcr ];
>  
> -    environment.systemPackages = with pkgs; [ cfg.package ];
> +    environment.systemPackages = with pkgs; [ cfg.package pinentry ];

ah, interesting. I misread that line, though it was "${pkgs.pinentry}.${cfg.agent.pinentryFlavor}", as that's more common

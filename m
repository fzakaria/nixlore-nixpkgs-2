From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnupg: add pinentry to systemPackages
Date: Tue, 16 Jun 2020 20:28:45 +0000
Message-ID: <90214.rc441122376@nixpkgs.nixlore.dev>
In-Reply-To: <90214.rc439875615@nixpkgs.nixlore.dev>
References: <90214@nixpkgs.nixlore.dev> <90214.rc439875615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90214#discussion_r441122376
X-GitHub-Login: Ma27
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

How about solving it just like it's done here: https://github.com/NixOS/nixpkgs/blob/7e9b1564e661026f42c09fb6cfa521dd4294c445/nixos/modules/programs/gnupg.nix#L97-L102

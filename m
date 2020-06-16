From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnupg: add pinentry to systemPackages
Date: Tue, 16 Jun 2020 21:23:31 +0000
Message-ID: <90214.rc441150351@nixpkgs.nixlore.dev>
In-Reply-To: <90214.rc439875615@nixpkgs.nixlore.dev>
References: <90214@nixpkgs.nixlore.dev> <90214.rc439875615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90214#discussion_r441150351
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

that's constructing a path, I don't think I can put just a path as an item to: `environment.systemPackages`

From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] less: improve default settings
Date: Sun, 03 Oct 2021 14:22:52 +0000
Message-ID: <139988.rc720836382@nixpkgs.nixlore.dev>
In-Reply-To: <139988.rc720807642@nixpkgs.nixlore.dev>
References: <139988@nixpkgs.nixlore.dev> <139988.rc720807642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139988#discussion_r720836382
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/less.nix b/nixos/modules/programs/less.nix
> @@ -35,7 +33,8 @@ in
>  
>      programs.less = {
>  
> -      enable = mkEnableOption "less";
> +      # since environment.nix sets PAGER=less, enable the less module by default
> +      enable = mkEnableOption "less" // { default = true; };

Done.

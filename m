From: "shanoaice" <shanoaice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] v2raya: init at unstable-2022-02-06
Date: Thu, 17 Feb 2022 13:04:14 +0000
Message-ID: <158554.rc809025872@nixpkgs.nixlore.dev>
In-Reply-To: <158554.rc808967269@nixpkgs.nixlore.dev>
References: <158554@nixpkgs.nixlore.dev> <158554.rc808967269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158554#discussion_r809025872
X-GitHub-Login: shanoaice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -0,0 +1,34 @@
> [...]
> +  options = {
> +    services.v2raya = {
> +      enable = lib.options.mkEnableOption "the v2rayA service";
> +    };
> +  };
> +
> +  config = lib.mkIf config.services.v2raya.enable {
> +    environment.systemPackages = [ pkgs.v2raya ];

The service is directly related and depends on the program, so I think it is necessary to have it added to the global package list.

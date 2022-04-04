From: "CameronNemo" <CameronNemo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Mon, 04 Apr 2022 17:59:57 +0000
Message-ID: <166894.rc842005474@nixpkgs.nixlore.dev>
In-Reply-To: <166894.rc841126283@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev> <166894.rc841126283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#discussion_r842005474
X-GitHub-Login: CameronNemo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/envoy.nix b/nixos/modules/services/networking/envoy.nix
> @@ -0,0 +1,76 @@
> [...]
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.envoy ];
> +    users.groups._envoy = { };
> +    users.users._envoy = {
> +      description = "Envoy service user";
> +      group = "_envoy";
> +      isSystemUser = true;
> +    };

Alright I figure most people will use journal, some will use /var/log/envoy, and a small number will use something different. They can probably figure it out for themselves. Added DynamicUser = true and LogsDirectory = "envoy".

From: "CameronNemo" <CameronNemo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Mon, 04 Apr 2022 19:27:03 +0000
Message-ID: <166894.rc842070346@nixpkgs.nixlore.dev>
In-Reply-To: <166894.rc842012597@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev> <166894.rc842012597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#discussion_r842070346
X-GitHub-Login: CameronNemo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/envoy.nix b/nixos/modules/services/networking/envoy.nix
> @@ -0,0 +1,74 @@
> [...]
> +      description = "Envoy reverse proxy";
> +      after = [ "network-online.target" ];
> +      requires = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = "${pkgs.envoy}/bin/envoy -c ${validateConfig conf}";
> +        User = "_envoy";
> +        Group = "_envoy";

alright then I removed them... just seems like a lot of distros are doing this (even for dynamic users) and it does not seem like a bad idea.

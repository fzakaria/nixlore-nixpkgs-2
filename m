From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Mon, 04 Apr 2022 18:56:11 +0000
Message-ID: <166894.rc842048303@nixpkgs.nixlore.dev>
In-Reply-To: <166894.rc842012597@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev> <166894.rc842012597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#discussion_r842048303
X-GitHub-Login: pennae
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

if you don't set User/Group systemd gurantees that no conflict will happen. for statically allocated names that may be a sensible approach, but here it's not necessary.

nixos doesn't follow this convention (in most places).

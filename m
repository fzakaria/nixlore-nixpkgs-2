From: "CameronNemo" <CameronNemo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Mon, 04 Apr 2022 18:47:20 +0000
Message-ID: <166894.rc842041633@nixpkgs.nixlore.dev>
In-Reply-To: <166894.rc842012597@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev> <166894.rc842012597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#discussion_r842041633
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

most distros I have come across (e.g. Debian, Void) use an underscore prefix for users they create to avoid conflicts with users created by admins

>When maintainers choose a new hardcoded or dynamically generated username for packages to use, they should start this username with an underscore. This minimizes collisions with locally created user accounts.

https://www.debian.org/doc/debian-policy/ch-opersys.html#introduction

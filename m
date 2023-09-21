From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Thu, 21 Sep 2023 06:19:55 +0000
Message-ID: <254813.rc1332527063@nixpkgs.nixlore.dev>
In-Reply-To: <254813.rc1332372316@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.rc1332372316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1332527063
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rosenpass.nix b/nixos/modules/services/networking/rosenpass.nix
> @@ -0,0 +1,178 @@
> [...]
> +      after = ["network-online.target"];
> +      path = [pkgs.wireguard-tools];
> +
> +      script = "${cfg.package}/bin/rosenpass exchange-config ${configFile}";
> +
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;

Probably yes.

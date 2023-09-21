From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Thu, 21 Sep 2023 02:34:02 +0000
Message-ID: <254813.rc1332372316@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1332372316
X-GitHub-Login: Majiir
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

Can `rosenpass` use `DynamicUser` instead of a fixed user/group?

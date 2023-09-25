From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Mon, 25 Sep 2023 22:18:31 +0000
Message-ID: <254813.rc1336438062@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1336438062
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rosenpass.nix b/nixos/modules/services/networking/rosenpass.nix
> @@ -0,0 +1,162 @@
> [...]
> +        '';
> +
> +        serviceConfig = {
> +          User = "rosenpass";
> +          Group = "rosenpass";
> +          DynamicUser = true;
> +          AmbientCapabilities = [ "CAP_NET_ADMIN" ];
> +          LoadCredential = "pqsk:${cfg.settings.secret_key}";

You might want to load the public key with `LoadCredential` as well. Otherwise, the dynamic `rosenpass` user will only be able to read the public key file if it is world-readable.

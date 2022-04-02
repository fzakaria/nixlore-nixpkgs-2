From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Sat, 02 Apr 2022 22:36:27 +0000
Message-ID: <166894.rc841126894@nixpkgs.nixlore.dev>
In-Reply-To: <166894.patch.1b4b16e1bdc7@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev> <166894.patch.1b4b16e1bdc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#discussion_r841126894
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/envoy.nix b/nixos/modules/services/networking/envoy.nix
> @@ -0,0 +1,76 @@
> [...]
> +        in
> +        {
> +          ExecStart = "${pkgs.envoy}/bin/envoy -c ${validateConfig conf}";
> +          User = "_envoy";
> +          Group = "_envoy";
> +          Restart = "no";
> +          CacheDirectory = "envoy";
> +          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";

reloading won't do you much good because the command line of the HUP'd process doesn't change, so it can't pick up the new config file. nixos services are restarted when their unit changes unless it's specifically requested to reload instead, which usually requires config file to be globally accessible.

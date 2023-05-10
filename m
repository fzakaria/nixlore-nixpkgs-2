From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/harmonia: init service
Date: Wed, 10 May 2023 09:16:19 +0000
Message-ID: <230550.rc1189607912@nixpkgs.nixlore.dev>
In-Reply-To: <230550.rc1189598723@nixpkgs.nixlore.dev>
References: <230550@nixpkgs.nixlore.dev> <230550.rc1189598723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230550#discussion_r1189607912
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/harmonia.nix b/nixos/modules/services/networking/harmonia.nix
> @@ -0,0 +1,95 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +
> +      environment = {
> +        NIX_REMOTE = "daemon";
> +        LIBEV_FLAGS = "4"; # go ahead and mandate epoll(2)
> +        CONFIG_FILE = lib.mkIf (configFile != null) configFile;
> +        SIGN_KEY_PATH = lib.mkIf (cfg.signKeyPath != null) "%d/sign-key";
> +        RUST_LOG = "info";

Make an option called logLevel, there are many other modules in nixpkgs that used RUST_LOG

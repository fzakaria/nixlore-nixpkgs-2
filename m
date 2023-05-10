From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/harmonia: init service
Date: Wed, 10 May 2023 09:13:31 +0000
Message-ID: <230550.rc1189600849@nixpkgs.nixlore.dev>
In-Reply-To: <230550.patch.76ffeaf06cf5@nixpkgs.nixlore.dev>
References: <230550@nixpkgs.nixlore.dev> <230550.patch.76ffeaf06cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230550#discussion_r1189600849
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/harmonia.nix b/nixos/modules/services/networking/harmonia.nix
> @@ -0,0 +1,95 @@
> [...]
> +      description = "harmonia binary cache service";
> +
> +      requires = [ "nix-daemon.socket" ];
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      environment = {
> +        NIX_REMOTE = "daemon";

Is setting NXI_REMOTE needed? Also what is LIBEV_FLAGS for?

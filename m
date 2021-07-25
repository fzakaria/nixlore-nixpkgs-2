From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/litestream: init
Date: Sun, 25 Jul 2021 11:48:45 +0000
Message-ID: <129468.rc676133311@nixpkgs.nixlore.dev>
In-Reply-To: <129468.patch.1dcfd1e3298d@nixpkgs.nixlore.dev>
References: <129468@nixpkgs.nixlore.dev> <129468.patch.1dcfd1e3298d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129468#discussion_r676133311
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/litestream/default.nix b/nixos/modules/services/network-filesystems/litestream/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +      description = "Litestream";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "networking.target" ];
> +      serviceConfig = {
> +        EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +        ExecStart = "${cfg.package}/bin/litestream replicate";
> +        Restart = "always";
> +        User = "litestream";

This is 100% correct, but personally I really like if you include `Group = "litestream";` even though it is redundant because it makes it very easy to spot that this service isn't using `nogroup`. Your call, but I appreciate if you add that.

From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/litestream: init
Date: Sun, 25 Jul 2021 13:36:50 +0000
Message-ID: <129468.rc676147819@nixpkgs.nixlore.dev>
In-Reply-To: <129468.rc676133311@nixpkgs.nixlore.dev>
References: <129468@nixpkgs.nixlore.dev> <129468.rc676133311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129468#discussion_r676147819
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

Not setting a group defaults to the primary group associated with `User`. So this is 100% correct... but your comment demonstrates why seeing a `Group` explicitly is a good idea.

FYI - you think it defaults to `root` or `nogroup` because if you don't specify a `User` the corresponding primary group of `root` is `root` **and** `nogroup` is default in NixOS for users which don't specify a group (though there is a PR to fix that too).

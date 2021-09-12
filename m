From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Spark: init module
Date: Sun, 12 Sep 2021 15:18:19 +0000
Message-ID: <137429.rc706852737@nixpkgs.nixlore.dev>
In-Reply-To: <137429.rc706825371@nixpkgs.nixlore.dev>
References: <137429@nixpkgs.nixlore.dev> <137429.rc706825371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137429#discussion_r706852737
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/spark/default.nix b/nixos/modules/services/cluster/spark/default.nix
> @@ -0,0 +1,151 @@
> [...]
> +        enable = mkEnableOption "Enable spark master service";
> +        bind = mkOption {
> +          type = types.str;
> +          description = "Address the spark master binds to";
> +          default = "127.0.0.1";
> +          example = "0.0.0.0";
> +        };
> +        restartIfChanged  = mkOption {

This option is very useful to have not just for this module, but for any service where a restart can have a significant impact. Some services like [vault](https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/services/security/vault.nix#L174) have `restartIfChanged` hardcoded to false because service starts in a "locked" state and requires manual intervention to unlock. In the case of spark, if you're running a production cluster with many applications running, you might want the option to defer a restart for a more convenient time. In some other setups you might have external schedulers to automatically restart jobs that filed due to a cluster restart, or you might have a cluster with ad-hoc applications that are okay with failures.

Even within the infrastructure of my team at work we have multiple clusters that need to have restartIfChanged set to true and false. We could do this through `systemd.services.*....`, but adding the option in the module is cleaner.

Outside of this module, I think it makes sense to have this option for a few other services where automatic restarts could be expensive, such as Elasticsearch and Hadoop. I'll open an issue to discuss those later.

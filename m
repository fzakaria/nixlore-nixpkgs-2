From: "Xiami2012" <Xiami2012@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/zookeeper: Take the same JRE we build zookeeper with by default
Date: Tue, 26 Apr 2022 10:57:53 +0000
Message-ID: <169310.rc858575756@nixpkgs.nixlore.dev>
In-Reply-To: <169310.rc857716119@nixpkgs.nixlore.dev>
References: <169310@nixpkgs.nixlore.dev> <169310.rc857716119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169310#discussion_r858575756
X-GitHub-Login: Xiami2012
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/zookeeper.nix b/nixos/modules/services/misc/zookeeper.nix
> @@ -114,6 +114,13 @@ in {
>        type = types.package;
>      };
>  
> +    jre = mkOption {
> +      description = "The JRE with which to run Zookeeper";
> +      default = cfg.package.passthru.jre;
> +      defaultText = literalExpression "pkgs.zookeeper.passthru.jre";

was copying code from nixos/modules/services/misc/apache-kafka.nix and didn't notice it. 😳 Thanks!

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/zookeeper: Take the same JRE we build zookeeper with by default
Date: Mon, 25 Apr 2022 14:49:23 +0000
Message-ID: <169310.rc857716119@nixpkgs.nixlore.dev>
In-Reply-To: <169310.patch.b43999bea087@nixpkgs.nixlore.dev>
References: <169310@nixpkgs.nixlore.dev> <169310.patch.b43999bea087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169310#discussion_r857716119
X-GitHub-Login: roberth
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

```suggestion
      default = cfg.package.jre;
      defaultText = literalExpression "pkgs.zookeeper.jre";
```

From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/litestream: init
Date: Thu, 08 Jul 2021 02:14:11 +0000
Message-ID: <129468.rc665820804@nixpkgs.nixlore.dev>
In-Reply-To: <129468.r701583085@nixpkgs.nixlore.dev>
References: <129468@nixpkgs.nixlore.dev> <129468.r701583085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129468#discussion_r665820804
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/litestream.nix b/nixos/modules/services/network-filesystems/litestream.nix
> @@ -0,0 +1,57 @@
> [...]
> +    package = mkOption {
> +      description = "Package to use.";
> +      default = pkgs.litestream;
> +      defaultText = "pkgs.litestream";
> +      type = types.package;
> +    };
> +
> +    config = mkOption {

Could we make this a `nix` attribute set? See https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md for motivation.

```
settings = mkOption {
  type = (pkgs.format.yaml {}).format;
  ...
};
```

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: refactor zones from a list to attrset
Date: Mon, 03 May 2021 12:50:49 +0000
Message-ID: <121172.rc625063187@nixpkgs.nixlore.dev>
In-Reply-To: <121172.rc625054734@nixpkgs.nixlore.dev>
References: <121172@nixpkgs.nixlore.dev> <121172.rc625054734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121172#discussion_r625063187
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -8,32 +8,40 @@ let
> [...]
>      };
> -    extraConfig = mkOption {
> -      type = types.str;
> -      description = "Extra zone config to be appended at the end of the zone section.";
> -      default = "";
> +
> +    config = {
> +      name = mkDefault name;

`mkForce` should only be required for overriding if it has the potential to have unintended or breaking side effects. For example, when you need to configure a service to output to systemd instead of a log file we should do that without a `mkDefault` like
```nix
{
  settings.logTo = "systemd";
}
```

such that users are required to use `mkForce` when overriding. In this case this breaks the assumption that service logs can be found in journald.

For things like default settings or names, using `mkDefault` is appropriate to allow overriding without `mkForce`.

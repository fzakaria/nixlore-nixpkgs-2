From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: Fix #154775, add test
Date: Fri, 14 Jan 2022 10:47:07 +0000
Message-ID: <154791.c1013010666@nixpkgs.nixlore.dev>
In-Reply-To: <154791@nixpkgs.nixlore.dev>
References: <154791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154791#issuecomment-1013010666
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running `adguardhome -w /tmp`, going through the setup process and just configuring it to listen on `lo` yields [this config](https://gist.github.com/CRTified/1da87d659fe3f82592f38cb1dd559591).
> 
> It defaults to these values with `schema_version` 12:
> 
> ```yaml
>   bind_hosts:
>   - 127.0.0.1
>   bootstrap_dns:
>   - 9.9.9.10
>   - 149.112.112.10
>   - 2620:fe::10
>   - 2620:fe::fe:10
> schema_version: 12
> ```
> 
> If they're the default one way or another, it would be fine for me to use them as default. Nonetheless, it might make the merging-step way harder if we keep them as separate option with a default, as we don't want to override the configured value in all cases.
> 
> I'd assume adding the mentioned assertion solves all this, as it prevents an invalid config as in your issue, while also keeping the module definition as simple as possible.

Why not just set that as default and merge whatever gets set, that way those settings will always be set and make `settings` default `{}`. Doesn't that solve all issues of validation, since it will be set if the user does not change it and removing is also not possible without explicitly setting a default value to `null` or `{}` in the `cfg.settings`?

So something like this:

```nix
defaultSettings = {
    bind_hosts = [ "127.0.0.1" ];
    bootstrap_dns = [ "9.9.9.10" "149.112.112.10" "2620:fe::10" "2620:fe::fe:10" ];
    schema_version = 12;
};

configFile = pkgs.writeTextFile {
    name = "AdGuardHome.yaml";
    text = builtins.toJSON (defaultSettings // cfg.settings // baseConfig);
    checkPhase = "${pkgs.adguardhome}/bin/adguardhome -c $out --check-config";
};
  ```

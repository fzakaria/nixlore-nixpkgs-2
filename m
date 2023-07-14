From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doas: add options for sudo shim
Date: Fri, 14 Jul 2023 22:40:14 +0000
Message-ID: <228387.rc1264223419@nixpkgs.nixlore.dev>
In-Reply-To: <228387.patch.eb2b42aea55f@nixpkgs.nixlore.dev>
References: <228387@nixpkgs.nixlore.dev> <228387.patch.eb2b42aea55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228387#discussion_r1264223419
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -237,6 +243,10 @@ in
>    ###### implementation
>  
>    config = mkIf cfg.enable {
> +    assertions = singleton {
> +      assertion = !(cfg.sudoShim.enable && config.security.sudo.enable);
> +      message = "security.doas.sudoShim.enable conflicts with security.sudo.enable";
> +    };

Personally I would just use this instead of singleton here. Easier to read for people who aren't as familiar with nixpkgs.lib and reduces the diff in case options are added in the future. (Also even without those I don't think using singleton is really gaining anything here, it's mainly nice as part of list concat together with `optional` and so on)

```suggestion
    assertions = [
      {
        assertion = !(cfg.sudoShim.enable && config.security.sudo.enable);
        message = "security.doas.sudoShim.enable conflicts with security.sudo.enable";
      }
    ];
```

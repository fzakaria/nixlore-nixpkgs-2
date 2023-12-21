From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Thu, 21 Dec 2023 20:46:29 +0000
Message-ID: <251687.rc1434501381@nixpkgs.nixlore.dev>
In-Reply-To: <251687.patch.7c448e8d44ce@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.patch.7c448e8d44ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1434501381
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,213 @@
> [...]
> +        # resolver 8.8.8.8 8.8.4.4 1.1.1.1 1.0.0.1 9.9.9.9 149.112.112.112 208.67.222.222 208.67.220.220;
> +        #
> +        # resolver = {};
> +
> +        virtualHosts = mkMerge [
> +          {
> +            "${mainDomain}" = {
> +              serverAliases = if isNull cfg.settings.httpSafeOrigin then [ ] else [ sandboxDomain ];

```suggestion
              serverAliases = lib.optionals (cfg.settings.httpSafeOrigin != null) [ sandboxDomain ];
```
isNull function deprecated and lib.optionals preferred over if true then [ ... ] else [] see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#syntax

From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Thu, 21 Dec 2023 20:42:45 +0000
Message-ID: <251687.rc1434499069@nixpkgs.nixlore.dev>
In-Reply-To: <251687.patch.7c448e8d44ce@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.patch.7c448e8d44ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1434499069
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,213 @@
> [...]
> +  # to a variable.
> +  cryptpadConfigFile = builtins.toFile "cryptpad_config.js" ''
> +    module.exports = ${builtins.toJSON cfg.settings}
> +  '';
> +
> +  # Derive domain names for Nginx configuration from Cryptpad configuration
> +  mainDomain = strings.removePrefix "https://" cfg.settings.httpUnsafeOrigin;
> +  sandboxDomain = if isNull cfg.settings.httpSafeOrigin then mainDomain else strings.removePrefix "https://" cfg.settings.httpSafeOrigin;

```suggestion
    if cfg.settings.httpSafeOrigin == null then
      mainDomain else strings.removePrefix "https://" cfg.settings.httpSafeOrigin;
```
`isNull` function may be deprecated. I wrote it earlier before I saw that.

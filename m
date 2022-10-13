From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: make usage of luaPackages less confusing
Date: Thu, 13 Oct 2022 00:24:46 +0000
Message-ID: <195732.rc994002038@nixpkgs.nixlore.dev>
In-Reply-To: <195732.patch.d2a35abcf541@nixpkgs.nixlore.dev>
References: <195732@nixpkgs.nixlore.dev> <195732.patch.d2a35abcf541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195732#discussion_r994002038
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
> @@ -106,15 +93,30 @@ let
> [...]
> +        inherit rocksSubdir;
> +        inherit requiredLuaRocks;
> +      };
> +      in
> +        ''
> +        ${generatedConfig}
> +        ${extraConfig}
> +        '';

```suggestion
    generatedConfig = luaLib.generateLuarocksConfig {
      externalDeps = externalDeps ++ externalDepsGenerated;
      inherit extraVariables requiredLuaRocks rocksSubdir;
    };
    luarocks_content = ''
      ${generatedConfig}
      ${extraConfig}
    '';
```

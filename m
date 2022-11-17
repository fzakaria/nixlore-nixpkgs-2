From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config.allowAliases: add NIXPKGS_ALLOW_ALIASES to have an easy way to
Date: Thu, 17 Nov 2022 13:11:53 +0000
Message-ID: <201619.rc1025170700@nixpkgs.nixlore.dev>
In-Reply-To: <201619.patch.19fa46203349@nixpkgs.nixlore.dev>
References: <201619@nixpkgs.nixlore.dev> <201619.patch.19fa46203349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201619#discussion_r1025170700
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -61,7 +61,14 @@ let
> [...]
> +      default =
> +        let
> +          envVar = builtins.getEnv "NIXPKGS_ALLOW_ALIASES";
> +        in
> +        if envVar != ""
> +        then envVar != "0"
> +        else true;
> +      defaultText = literalExpression ''builtins.getEnv "NIXPKGS_ALLOW_ALIASES" == "1" || true'';

```suggestion
      defaultText = literalMD ''`true` unless `getEnv "NIXPKGS_ALLOW_ALIASES" == "0"`'';
```

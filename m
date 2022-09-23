From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 23 Sep 2022 21:18:30 +0000
Message-ID: <177272.rc979070682@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r979070682
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -117,6 +114,40 @@ let
> [...]
> +        pattern: (simpleCheck pattern) || (nameCheck pattern)
> +      else
> +        simpleCheck;
> +    in
> +      builtins.getEnv "NIXPKGS_IGNORE_WARNINGS" == "1" ||
> +      lib.any check config.ignoreWarnings;
> +  # The (most specific) pattern that will ignore this warning when added to the configuration
> +  warningIgnorePattern = attrs: warning: "${lib.getName attrs}.${warning.name or warning.kind}";

```suggestion
  ignoreWarning = pkg: warning:
    let
      pkgName = lib.getName pkg;
      simpleCheck = pattern:
        pattern == "*.*" ||
        pattern == "${pkgName}.*" ||
        pattern == "${pkgName}.${warning.kind}" ||
        pattern == "*.${warning.kind}";
      nameCheck = pattern:
        pattern == "${pkgName}.${warning.name}" ||
        pattern == "*.${warning.name}";
      check = if warning ? name then
        pattern: (simpleCheck pattern) || (nameCheck pattern)
      else
        simpleCheck;
    in
      builtins.getEnv "NIXPKGS_IGNORE_WARNINGS" == "1" ||
      lib.any check config.ignoreWarnings;
  # The (most specific) pattern that will ignore this warning when added to the configuration
  warningIgnorePattern = pkg: warning: "${lib.getName pkg}.${warning.name or warning.kind}";
```

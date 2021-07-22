From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agdaPackages: Don't build broken packages on hydra
Date: Thu, 22 Jul 2021 15:17:50 +0000
Message-ID: <131089.rc674908756@nixpkgs.nixlore.dev>
In-Reply-To: <131089.patch.85e2f849507e@nixpkgs.nixlore.dev>
References: <131089@nixpkgs.nixlore.dev> <131089.patch.85e2f849507e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131089#discussion_r674908756
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -76,6 +77,7 @@ let
>            find -not \( -path ${everythingFile} -or -path ${lib.interfaceFile everythingFile} \) -and \( ${concatMapStringsSep " -or " (p: "-name '*.${p}'") (extensions ++ extraExtensions)} \) -exec cp -p --parents -t "$out" {} +
>            runHook postInstall
>          '';
> +        meta = if meta ? broken && meta.broken then meta // { hydraPlatforms = lib.platforms.none; } else meta;

Looks good, small suggestion which is only a refactor:

```suggestion
        meta = if meta.broken or false then meta // { hydraPlatforms = lib.platforms.none; } else meta;
```

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level.nix: add forbiddenDependenciesRegex option
Date: Fri, 02 Dec 2022 18:52:56 +0000
Message-ID: <203956.rc1038434753@nixpkgs.nixlore.dev>
In-Reply-To: <203956.patch.a34d7b67fd83@nixpkgs.nixlore.dev>
References: <203956@nixpkgs.nixlore.dev> <203956.patch.a34d7b67fd83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203956#discussion_r1038434753
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -298,8 +310,26 @@ in
> [...]
>              "$out/configuration.nix"
> +        '' +
> +      optionalString
> +        (config.system.forbiddenDependenciesRegex != "")
> +        ''
> +          if [[ $forbiddenDependenciesRegex != "" && -n $closureInfo ]]; then
> +            if forbiddenPaths="$(grep -E -- "$forbiddenDependenciesRegex" $closureInfo/store-paths)"; then
> +              echo -e "System closure $out contains the following disallowed paths:\n $forbiddenPaths"

```suggestion
              echo -e "System closure $out contains the following disallowed paths:\n$forbiddenPaths"
```

A single space on the first line only seems like it would look out of place.

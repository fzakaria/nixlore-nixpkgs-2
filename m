From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: build from source
Date: Tue, 28 Mar 2023 17:59:16 +0000
Message-ID: <218923.rc1150980438@nixpkgs.nixlore.dev>
In-Reply-To: <218923.r1361642203@nixpkgs.nixlore.dev>
References: <218923@nixpkgs.nixlore.dev> <218923.r1361642203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218923#discussion_r1150980438
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
> @@ -13,21 +13,21 @@ npmInstallHook() {
> [...]
>      while IFS=" " read -ra bin; do
>          mkdir -p "$out/bin"
>          makeWrapper @hostNode@ "$out/bin/${bin[0]}" --add-flags "$packageOut/${bin[1]}"
>      done < <(@jq@ --raw-output '(.bin | type) as $typ | if $typ == "string" then
>          .name + " " + .bin
>          elif $typ == "object" then .bin | to_entries | map(.key + " " + .value) | join("\n")
> -        else "invalid type " + $typ | halt_error end' package.json)
> +        else "invalid type " + $typ | halt_error end' ${npmWorkspacePrefix}package.json)

```suggestion
        else "invalid type " + $typ | halt_error end' "${npmWorkspacePrefix}package.json")
```

This needs quoting

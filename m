From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2022.11.11881005 -> 2022.15.12711056
Date: Wed, 28 Sep 2022 20:19:48 +0000
Message-ID: <191145.rc982826006@nixpkgs.nixlore.dev>
In-Reply-To: <191145.patch.1dde052d3c8b@nixpkgs.nixlore.dev>
References: <191145@nixpkgs.nixlore.dev> <191145.patch.1dde052d3c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191145#discussion_r982826006
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/python/default.nix b/pkgs/applications/editors/vscode/extensions/python/default.nix
> @@ -41,7 +48,34 @@ vscode-utils.buildVscodeMarketplaceExtension {
> [...]
> +      curl -Lo $tmp $(echo ${(import ../mktplcExtRefToFetchArgs.nix mktplcRef).url} | sed "s|${mktplcRef.version}|$version|")
> +      hash=$(nix hash file --type sha256 --base32 --sri $tmp)
> +      sed -i -e "s|${mktplcRef.sha256}|$hash|" -e "s|${mktplcRef.version}|$version|" pkgs/applications/editors/vscode/extensions/python/default.nix
> +    fi
> +  '';
> +
>    meta = with lib; {
> +    homepage = "https://marketplace.visualstudio.com/items?itemName=ms-python.python";

```suggestion
    downloadPage = "https://marketplace.visualstudio.com/items?itemName=ms-python.python";
    homepage = "https://github.com/Microsoft/vscode-python";
```

changelog is missing too.

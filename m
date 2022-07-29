From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc-cli: fix `installPhase`
Date: Fri, 29 Jul 2022 11:57:06 +0000
Message-ID: <183398.rc933162364@nixpkgs.nixlore.dev>
In-Reply-To: <183398.patch.15e28e03bd00@nixpkgs.nixlore.dev>
References: <183398@nixpkgs.nixlore.dev> <183398.patch.15e28e03bd00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183398#discussion_r933162364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/hedgedoc-cli/default.nix b/pkgs/tools/admin/hedgedoc-cli/default.nix
> @@ -14,16 +14,16 @@ stdenv.mkDerivation {
> [...]
>    installPhase = ''
>      runHook preInstall
> -    install -Dm0755 -t $out/bin $src/bin/codimd
> -    ln -s $out/bin/codimd $out/bin/hedgedoc-cli
> +    makeWrapper $src/bin/codimd $out/bin/codimd \
> +      --prefix PATH : ${lib.makeBinPath [ jq wget curl ]}
> +    makeWrapper $src/bin/codimd $out/bin/hedgedoc-cli \
> +      --prefix PATH : ${lib.makeBinPath [ jq wget curl ]}

```suggestion
    ln -s $out/bin/codimd $out/bin/hedgedoc-cli
```

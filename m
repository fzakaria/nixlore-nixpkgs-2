From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc-cli: fix `installPhase`
Date: Fri, 29 Jul 2022 11:56:27 +0000
Message-ID: <183398.rc933161753@nixpkgs.nixlore.dev>
In-Reply-To: <183398.patch.15e28e03bd00@nixpkgs.nixlore.dev>
References: <183398@nixpkgs.nixlore.dev> <183398.patch.15e28e03bd00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183398#discussion_r933161753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/hedgedoc-cli/default.nix b/pkgs/tools/admin/hedgedoc-cli/default.nix
> @@ -14,16 +14,16 @@ stdenv.mkDerivation {
> [...]
>    ];
>  
>    installPhase = ''
>      runHook preInstall
> -    install -Dm0755 -t $out/bin $src/bin/codimd
> -    ln -s $out/bin/codimd $out/bin/hedgedoc-cli
> +    makeWrapper $src/bin/codimd $out/bin/codimd \
> +      --prefix PATH : ${lib.makeBinPath [ jq wget curl ]}

```suggestion
    wrapProgram $out/bin/codimd \
      --prefix PATH : ${lib.makeBinPath [ jq wget curl ]}
```
otherwise we have a reference to source. I think you might also need to copy the script first

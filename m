From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.graphql-language-service-cli: init at 3.2.26
Date: Wed, 08 Jun 2022 00:15:18 +0000
Message-ID: <176463.rc891807276@nixpkgs.nixlore.dev>
In-Reply-To: <176463.patch.3db738e71efe@nixpkgs.nixlore.dev>
References: <176463@nixpkgs.nixlore.dev> <176463.patch.3db738e71efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176463#discussion_r891807276
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -148,6 +148,14 @@ final: prev: {
>      meta = oldAttrs.meta // { broken = since "10"; };
>    });
>  
> +  graphql-language-service-cli = prev.graphql-language-service-cli.override {
> +    nativeBuildInputs = [ pkgs.makeWrapper ];
> +    postInstall = ''
> +      wrapProgram "$out/bin/graphql-lsp" \
> +      --prefix NODE_PATH : ${final.graphql}/lib/node_modules

```suggestion
        --prefix NODE_PATH : ${final.graphql}/lib/node_modules
```

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.postcss-cli: fix execution of binary
Date: Mon, 12 Jul 2021 16:01:22 +0000
Message-ID: <130027.rc668060301@nixpkgs.nixlore.dev>
In-Reply-To: <130027.patch.87f17088729d@nixpkgs.nixlore.dev>
References: <130027@nixpkgs.nixlore.dev> <130027.patch.87f17088729d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130027#discussion_r668060301
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -202,6 +202,15 @@ let
>        '';
>      };
>  
> +    postcss-cli = super.postcss-cli.override {
> +      nativeBuildInputs = [ pkgs.makeWrapper ];
> +      postInstall = ''
> +        wrapProgram "$out/bin/postcss" \
> +        --prefix NODE_PATH : ${self.postcss}/lib/node_modules

```suggestion
          --prefix NODE_PATH : ${self.postcss}/lib/node_modules
```

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.tsun: add typescript dependency
Date: Tue, 16 Jun 2020 07:32:09 +0000
Message-ID: <90326.rc440643389@nixpkgs.nixlore.dev>
In-Reply-To: <90326.patch.cd9b4e02d0be@nixpkgs.nixlore.dev>
References: <90326@nixpkgs.nixlore.dev> <90326.patch.cd9b4e02d0be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90326#discussion_r440643389
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -131,6 +131,14 @@ let
>        '';
>      };
>  
> +    tsun-bin = super.tsun.overrideAttrs (oldAttrs: {

What do you mean by "library usage" - I don't anyone is using `nodePackages` as a library? I would go for overriding `tsun` directly:

```suggestion
    tsun = super.tsun.overrideAttrs (oldAttrs: {
```

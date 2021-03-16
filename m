From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: Add withPlugins
Date: Tue, 16 Mar 2021 20:14:50 +0000
Message-ID: <116547.rc595508468@nixpkgs.nixlore.dev>
In-Reply-To: <116547.patch.6f508c23222e@nixpkgs.nixlore.dev>
References: <116547@nixpkgs.nixlore.dev> <116547.patch.6f508c23222e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116547#discussion_r595508468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -71,6 +71,36 @@ let
> [...]
> +            name = lib.strings.getName drv;
> +          in
> +          {
> +            name =
> +              (lib.strings.removePrefix "tree-sitter-"
> +                (lib.strings.removeSuffix "-grammar" name))
> +              +
> +              stdenv.hostPlatform.extensions.sharedLibrary;

```suggestion
              + stdenv.hostPlatform.extensions.sharedLibrary;
```

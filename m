From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixpkgs/NixOS manuals: devmode feature
Date: Wed, 12 Jul 2023 19:16:21 +0000
Message-ID: <243062.rc1261628189@nixpkgs.nixlore.dev>
In-Reply-To: <243062.patch.13aeddb92667@nixpkgs.nixlore.dev>
References: <243062@nixpkgs.nixlore.dev> <243062.patch.13aeddb92667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243062#discussion_r1261628189
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -85,11 +85,22 @@ let
> [...]
> +
> +  outputPath="share/doc/nixpkgs";
> +
> +  web-devmode = import ../pkgs/tools/nix/web-devmode.nix {
> +    inherit pkgs;
> +    buildCommand = "nix-build --out-link $out_link";
> +    inherit outputPath;
> +    indexPath = "/manual.html";

```suggestion
    indexPath = "manual.html";
```
requiring an explicit `/` is going to cause problems eventually

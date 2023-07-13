From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixpkgs/NixOS manuals: devmode feature
Date: Thu, 13 Jul 2023 12:54:02 +0000
Message-ID: <243062.rc1262516753@nixpkgs.nixlore.dev>
In-Reply-To: <243062.rc1261628189@nixpkgs.nixlore.dev>
References: <243062@nixpkgs.nixlore.dev> <243062.rc1261628189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243062#discussion_r1262516753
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

conflicting requirements here: as a filesystem path it's relative to `outputPath`, as a url path component it's absolute. since we're mostly dealing with filesystem paths in the nix bit it seems reasonable to treat *all* paths as filesystem paths, or to rename this attribute to clarify that it's a url component.

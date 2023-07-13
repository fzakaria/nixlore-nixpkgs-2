From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixpkgs/NixOS manuals: devmode feature
Date: Thu, 13 Jul 2023 08:42:42 +0000
Message-ID: <243062.rc1262225620@nixpkgs.nixlore.dev>
In-Reply-To: <243062.rc1261628189@nixpkgs.nixlore.dev>
References: <243062@nixpkgs.nixlore.dev> <243062.rc1261628189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243062#discussion_r1262225620
X-GitHub-Login: mightyiam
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

I'm not sure what kind of problems you're thinking about. To be clear, this is a URL path. This is the path that will be opened in the browser. It is passed, as is, as an argument to `live-server` CLI. So, I suppose it should be absolute.

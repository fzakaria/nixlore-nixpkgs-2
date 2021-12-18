From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sat, 18 Dec 2021 17:15:33 +0000
Message-ID: <149532.rc771845711@nixpkgs.nixlore.dev>
In-Reply-To: <149532.rc771844191@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.rc771844191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r771845711
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -36,6 +60,43 @@ let
> [...]
> +              (t == "directory" -> baseNameOf n != "tests")
> +              && (t == "file" -> hasSuffix ".nix" n)
> +            );
> +      in
> +        pkgs.runCommand "lazy-options.json" {
> +          libPath = filter "${toString pkgs.path}/lib";
> +          pkgsLibPath = filter "${toString pkgs.path}/pkgs/pkgs-lib";
> +          nixosPath = filter "${toString pkgs.path}/nixos";

copying the full `pkgs.path` is really expensive, to the point where it's not worth the effort of splitting the docs build at all. if there was a "use this store path exactly without copying" we'd love to use that instead of copying peacemeal, but that wouldn't help use cases that pin nixpkgs to a non-store path either :(

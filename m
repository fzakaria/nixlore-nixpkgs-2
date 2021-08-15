From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/formats: fix #133802
Date: Sun, 15 Aug 2021 12:17:05 +0000
Message-ID: <133807.rc689080849@nixpkgs.nixlore.dev>
In-Reply-To: <133807.rc689004657@nixpkgs.nixlore.dev>
References: <133807@nixpkgs.nixlore.dev> <133807.rc689004657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133807#discussion_r689080849
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -48,13 +48,19 @@ rec {
> [...]
>          description = "YAML value";
>        };
> +      generate = name: value: pkgs.runCommandNoCC name {
> +        nativeBuildInputs = [ pkgs.yq ];
> +        value = builtins.toJSON value;
> +        passAsFile = [ "value" ];
> +      } ''
> +        yq --yaml-output '.' "$valuePath" > $out

I've tested `json2yaml`, that's pretty nice and straightforward. Changed that part too.

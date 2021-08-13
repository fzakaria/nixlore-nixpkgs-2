From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/formats: fix #133802
Date: Fri, 13 Aug 2021 22:05:33 +0000
Message-ID: <133807.rc688803493@nixpkgs.nixlore.dev>
In-Reply-To: <133807.patch.776c94dd2d7e@nixpkgs.nixlore.dev>
References: <133807@nixpkgs.nixlore.dev> <133807.patch.776c94dd2d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133807#discussion_r688803493
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -55,6 +55,13 @@ rec {
> [...]
>        };
> +      generate = name: value: pkgs.runCommandNoCC name {
> +        nativeBuildInputs = [ pkgs.yq ];
> +        value = builtins.toJSON value;
> +        passAsFile = [ "value" ];
> +      } ''
> +        yq --yaml-output '.' "$valuePath" > $out
> +      '';

Please remove the comment from line 51.

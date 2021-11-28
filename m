From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: fix multi-plugin-dir path
Date: Sun, 28 Nov 2021 19:16:01 +0000
Message-ID: <147670.rc757938822@nixpkgs.nixlore.dev>
In-Reply-To: <147670.rc757890248@nixpkgs.nixlore.dev>
References: <147670@nixpkgs.nixlore.dev> <147670.rc757890248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147670#discussion_r757938822
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -139,9 +139,18 @@ in
> [...]
> -          ExecStart = "${cfg.package}/bin/nomad agent -config=/etc/nomad.json" +
> +          ExecStart =
> +            let
> +              pluginDir = pkgs.runCommandNoCC "plugin"
> +                { preferLocalBuild = true; }
> +                ''
> +                  mkdir -p $out/bin/
> +                  ${lib.concatStringsSep "\n" (map (p: "ln -s ${p}/bin/* $out/bin") cfg.extraPlugins)}

![image](https://user-images.githubusercontent.com/21156405/143782526-7c3085b7-c641-4652-9f88-fab6ae3c3c26.png)
Yeh. I did, it works well for me, and tested with both podman and nix.

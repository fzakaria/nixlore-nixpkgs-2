From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: fix multi-plugin-dir path
Date: Sun, 28 Nov 2021 19:23:13 +0000
Message-ID: <147670.rc757939564@nixpkgs.nixlore.dev>
In-Reply-To: <147670.rc757890248@nixpkgs.nixlore.dev>
References: <147670@nixpkgs.nixlore.dev> <147670.rc757890248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147670#discussion_r757939564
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

> Additionally, even if you weren't creating $out/bin above, what does it mean to create a symlink to a glob? I don't think that's a valid use of ln.

the plugin-dir flag does not support several flags in search dir. So, we need a dir which included all of bin execs in there. Also, I think the `buildEnv` is better than `runCommand` for creating bin links.

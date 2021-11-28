From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: fix multi-plugin-dir path
Date: Sun, 28 Nov 2021 12:35:01 +0000
Message-ID: <147670.rc757890248@nixpkgs.nixlore.dev>
In-Reply-To: <147670.patch.b5a3f795c33a@nixpkgs.nixlore.dev>
References: <147670@nixpkgs.nixlore.dev> <147670.patch.b5a3f795c33a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147670#discussion_r757890248
X-GitHub-Login: cpcloud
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

Did you try running this code?

If I'm reading this correctly you'll generate a line like this for every plugin in `cfg.extraPlugins`:

```sh
ln -s foo_plugin/bin/* $out/bin
```

Since you're creating `$out/bin` with `mkdir` above, you can't then symlink `$out/bin` to something else.

Additionally, even if you weren't creating `$out/bin` above, what does it mean to create a symlink to a glob? I don't think that's a valid use of `ln`.

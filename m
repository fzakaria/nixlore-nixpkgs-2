From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] plover.dev-with-plugins: init
Date: Tue, 17 Aug 2021 16:37:15 +0000
Message-ID: <119702.rc690540009@nixpkgs.nixlore.dev>
In-Reply-To: <119702.rc687039275@nixpkgs.nixlore.dev>
References: <119702@nixpkgs.nixlore.dev> <119702.rc687039275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119702#discussion_r690540009
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -24,32 +29,78 @@
> [...]
> +      description = "OpenSteno Plover stenography software plugin manager";
> +      homepage = "https://github.com/benoit-pierre/plover_plugins_manager";
> +      license = licenses.gpl2Plus;
> +      maintainers = with maintainers; [ evils ];
> +    };
> +  };
> +
> +  dev-with-plugins = dev.overrideAttrs (old: {

This can be done with `makeWrapper` using the `--run` flag and a `'`-quoted argument to it using `$HOME`, you can see how my emacs config using Nix does similar [here](https://github.com/lambdadog/emacs-config/blob/bb49dd356a6c2e9c37ab0c0b1b1144f2497acb95/emacsWithConfig/default.nix#L24)

I imagine something like (assuming the variable needed is `SITE_PACKAGES` and both the plugin manager and plover would read from it correctly)

```bash
makeWrapper "PATH/TO/PLOVER/EXECUTABLE" "$out/bin/plover"
  --run 'mkdir -p "$HOME/PATH/TO/YOUR/SITEPACKAGES"'
  --run 'export SITE_PACKAGES="$HOME/PATH/TO/YOUR/SITEPACKAGES"'
```

would work.

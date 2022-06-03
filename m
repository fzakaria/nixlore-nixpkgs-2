From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 03 Jun 2022 11:08:24 +0000
Message-ID: <175919.rc888846947@nixpkgs.nixlore.dev>
In-Reply-To: <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r888846947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -0,0 +1,216 @@
> [...]
> +    installPhase = old.installPhase + ''
> +      ln -s ${localSettingsFile} $out/opt/healthchecks/hc/local_settings.py
> +    '';
> +  }));
> +  healthchecksManageScript = with pkgs; (writeScriptBin "healthchecks" ''
> +    #!${stdenv.shell}
> +    export PYTHONPATH=${pkg.pythonPath}
> +    sudo -u healthchecks ${pkg}/bin/healthchecks "$@"

```suggestion
    ${pkg}/bin/healthchecks "$@"
```
We should already be that user when executing

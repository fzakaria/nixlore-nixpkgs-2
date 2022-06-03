From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 03 Jun 2022 13:07:11 +0000
Message-ID: <175919.rc888927075@nixpkgs.nixlore.dev>
In-Reply-To: <175919.rc888847257@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.rc888847257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r888927075
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -0,0 +1,216 @@
> [...]
> +
> +      ${cfg.extraConfig}
> +    '';
> +  };
> +  pkg = (pkgs.healthchecks.overrideAttrs (old: {
> +    installPhase = old.installPhase + ''
> +      ln -s ${localSettingsFile} $out/opt/healthchecks/hc/local_settings.py
> +    '';

Another approach would be to create an extra directory in the nix store, containing both the default config and our changes, and put that in PYTHON_PATH before the default one, so effectively shadowing the one in the package. 
that would be similar to how nixos/modules/services/monitoring/graphite.nix does it. 

The thing is, we would need to patch BASE_DIR then in order to keep it working. Just patching settings.py to replace 
```
# Read additional configuration from hc/local_settings.py if it exists
if os.path.exists(os.path.join(BASE_DIR, "hc/local_settings.py")):
    from .local_settings import *
```
with a fixed but might be better, but again, we would need a pre-defined path for that. We could use something like /etc/healthchecks/settings.py for that. What do you think?

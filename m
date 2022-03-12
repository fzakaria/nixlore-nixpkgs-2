From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 12 Mar 2022 12:21:13 +0000
Message-ID: <162624.rc825293634@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.dbd49febb5c5@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.dbd49febb5c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r825293634
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -0,0 +1,227 @@
> [...]
> +  })).override {
> +    plugins = ps: ((cfg.plugins ps)
> +      ++ optional cfg.enableLdap [ ps.django-auth-ldap ]);
> +  };
> +  netboxManageScript = with pkgs; (writeScriptBin "netbox-manage" ''
> +    #!${stdenv.shell}
> +    export PYTHONPATH=${pkg.pythonPath}
> +    sudo -u netbox ${pkg}/bin/netbox "$@"

This is hard expectation on sudo being in PATH, where people may be using other solutions like doas or none. Also not a biggie, just wanted to point that limitation out right now.

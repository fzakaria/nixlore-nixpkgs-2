From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 05 Mar 2022 18:50:10 +0000
Message-ID: <162624.rc820136662@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.dbd49febb5c5@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.dbd49febb5c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r820136662
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -0,0 +1,187 @@
> [...]
> +      after = [ "network.target" ];
> +      preStart = ''
> +        ${pkg}/bin/python ${pkg}/opt/netbox/netbox/manage.py migrate
> +        ${pkg}/bin/python ${pkg}/opt/netbox/netbox/manage.py trace_paths --no-input
> +        ${pkg}/bin/python ${pkg}/opt/netbox/netbox/manage.py collectstatic --no-input
> +        ${pkg}/bin/python ${pkg}/opt/netbox/netbox/manage.py remove_stale_contenttypes --no-input
> +      '';
> +

Then use `pkg.pythonPath` to pass the python dependencies into in the systemd unit's environment.

```suggestion
      environment = {
        PYTHONPATH = pkg.pythonPath; # this is the result of `makePythonPath` put into passthru
      };
```

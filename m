From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Sun, 05 Jun 2022 09:10:35 +0000
Message-ID: <175919.rc889669696@nixpkgs.nixlore.dev>
In-Reply-To: <175919.rc889600753@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.rc889600753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r889669696
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -0,0 +1,184 @@
> [...]
> +  } // cfg.extraConfig;
> +
> +  environmentFile = pkgs.writeText "healthchecks-environment" (lib.generators.toKeyValue {} environment);
> +
> +  healthchecksManageScript = with pkgs; (writeShellScriptBin "healthchecks" ''
> +    sudo -u healthchecks sh <<EOF
> +      export $(cat ${environmentFile} | xargs);
> +      ${pkg}/bin/healthchecks $@

This wouldn't work as expected as multiple command line args to the script would be passed as a single string. e.g.

Current: 
```sh
$ healthchecks help check
usage: manage.py check [-h] [--tag TAGS] [--list-tags] [--deploy] [--fail-level {CRITICAL,ERROR,WARNING,INFO,DEBUG}] [--database DATABASES] [--version] [-v {0,1,2,3}] [--settings SETTINGS] [--pythonpath PYTHONPATH] [--traceback] [--no-color] [--force-color] [app_label ...]

Checks the entire Django project for potential problems.
[...]
```

With your change: 
```sh
$ healthchecks help check
Unknown command: 'help check'. Did you mean check?
Type 'manage.py help' for usage.
```

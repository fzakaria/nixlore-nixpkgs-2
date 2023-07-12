From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Wed, 12 Jul 2023 16:00:44 +0000
Message-ID: <201562.rc1261398493@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1256482184@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1256482184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1261398493
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery.nix b/nixos/modules/services/monitoring/osquery.nix
> @@ -0,0 +1,114 @@
> [...]
> +        # Use the conf derivation if not otherwise specified.
> +        ({ config_path = conf; } // cfg.flags)));
> +
> +  osqueryi = pkgs.runCommand "osqueryi" { nativeBuildInputs = [ pkgs.makeWrapper ]; } ''
> +    mkdir -p $out/bin
> +    ln -s ${pkgs.osquery}/bin/osqueryi $out/bin/osqueryi
> +    wrapProgram $out/bin/osqueryi \
> +      --add-flags "--flagfile ${flagfile}"

But IIUC, i would then have to wrap the osquery package here to set the environment variable. Is it correct?
So, outside of the module, i don't see how it is easier to type
```
ENV=path/to/flagfile osqueryi
``` 
than
```
osqueryi --flagfile path/to/flagfile
```
Moreoever, it wouldn't be documented.

hm, I should be missing something :thinking:

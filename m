From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 28 Sep 2022 19:58:15 +0000
Message-ID: <192285.rc982809568@nixpkgs.nixlore.dev>
In-Reply-To: <192285.r1124277029@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.r1124277029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r982809568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/akkoma.nix b/nixos/modules/services/networking/akkoma.nix
> @@ -0,0 +1,608 @@
> [...]
> +      -u ${lib.escapeShellArg cfg.user } \
> +      -g ${lib.escapeShellArg cfg.group} \
> +      ${lib.escapeShellArg cfg.dist.cookie._secret} \
> +      >"$RUNTIME_DIRECTORY/COOKIE"
> +  '';
> +
> +  reloadScript = pkgs.writers.writeBashBin "akkomaReload" ''
> +    set -e -u -o pipefail

```suggestion
    set -euo pipefail
```

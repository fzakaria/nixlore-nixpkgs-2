From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress6_1: init at 6.1.1
Date: Wed, 04 Jan 2023 18:15:38 +0000
Message-ID: <209025.rc1061762510@nixpkgs.nixlore.dev>
In-Reply-To: <209025.patch.f9d1f80045d3@nixpkgs.nixlore.dev>
References: <209025@nixpkgs.nixlore.dev> <209025.patch.f9d1f80045d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209025#discussion_r1061762510
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/generic.nix b/pkgs/servers/web-apps/wordpress/generic.nix
> @@ -0,0 +1,36 @@
> [...]
> +  passthru.tests = {
> +    inherit (nixosTests) wordpress;
> +  };
> +
> +  passthru.updateScript = writeScript "update.sh" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell -i bash -p common-updater-scripts jq
> +    set -eu -o pipefail

```suggestion
    set -euo pipefail
```

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigbee2mqtt: enable nixpkgs-update to find update script
Date: Mon, 07 Nov 2022 21:21:15 +0000
Message-ID: <200075.rc1015911711@nixpkgs.nixlore.dev>
In-Reply-To: <200075.patch.6008f4ec11e0@nixpkgs.nixlore.dev>
References: <200075@nixpkgs.nixlore.dev> <200075.patch.6008f4ec11e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200075#discussion_r1015911711
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zigbee2mqtt/update.sh b/pkgs/servers/zigbee2mqtt/update.sh
> @@ -1,8 +1,11 @@
>  #!/usr/bin/env nix-shell
> -#! nix-shell -I nixpkgs=../../.. -i bash -p nodePackages.node2nix curl jq nix-update common-updater-scripts
> +#! nix-shell -i bash -p nodePackages.node2nix curl jq nix-update common-updater-scripts
>  
>  set -euo pipefail
>  
> +SCRIPT_DIR=$(dirname "$0")

```suggestion
SCRIPT_DIR="$(dirname "$0")"
```

or it'll break with spaces in the path

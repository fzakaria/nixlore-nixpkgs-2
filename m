From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackfire: 2.5.2 -> 2.8.0
Date: Thu, 21 Apr 2022 21:55:45 +0000
Message-ID: <169618.rc855622122@nixpkgs.nixlore.dev>
In-Reply-To: <169618.rc855585909@nixpkgs.nixlore.dev>
References: <169618@nixpkgs.nixlore.dev> <169618.rc855585909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169618#discussion_r855622122
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackfire/default.nix b/pkgs/development/tools/misc/blackfire/default.nix
> @@ -2,64 +2,101 @@
> [...]
>    passthru = {
>      updateScript = writeShellScript "update-${pname}" ''
>        export PATH="${lib.makeBinPath [ curl jq common-updater-scripts ]}"
> -      update-source-version "$UPDATE_NIX_ATTR_PATH" "$(curl https://blackfire.io/api/v1/releases | jq .cli --raw-output)"
> +      export NEW_VERSION=$(curl -s https://blackfire.io/api/v1/releases | jq .cli --raw-output)
> +
> +      for platform in ${lib.concatStringsSep " " meta.platforms}; do
> +        update-source-version "blackfire" "$NEW_VERSION" "--system=$platform" --ignore-same-hash

nvm I am lost. I will quickly finish this and then go sleep 😂

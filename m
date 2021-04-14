From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.sdk_5_0: 5.0.200 -> 5.0.202 and fix build failure of `osu-lazer` and `ryujinx`
Date: Wed, 14 Apr 2021 21:10:39 +0000
Message-ID: <119456.rc613589428@nixpkgs.nixlore.dev>
In-Reply-To: <119456@nixpkgs.nixlore.dev>
References: <119456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119456#discussion_r613589428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ryujinx/updater.sh b/pkgs/misc/emulators/ryujinx/updater.sh
> @@ -1,8 +1,14 @@
> [...]
>  
> +# Requires in-tree dotnet-sdk_5.
> +if [[ "$1" != "--in-nix-shell" ]]; then
> +    sleep 0.5 # Avoid exec bomb.
> +    exec nix-shell -p "with import ../../../.. {}; [ coreutils gnused curl common-updater-scripts nix-prefetch-git jq dotnet-sdk_5 ]" \
> +        --run "exec ./updater.sh --in-nix-shell"
> +fi
> +

Please revert this.

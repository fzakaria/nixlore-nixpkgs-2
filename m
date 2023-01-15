From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] deepin(library): init at 20.8
Date: Sun, 15 Jan 2023 14:32:43 +0000
Message-ID: <210477.rc1070608467@nixpkgs.nixlore.dev>
In-Reply-To: <210477.rc1070472007@nixpkgs.nixlore.dev>
References: <210477@nixpkgs.nixlore.dev> <210477.rc1070472007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210477#discussion_r1070608467
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      for file in $(grep -rl "${x}")
> +      do
> +        echo -- $file
> +        substituteInPlace $file \
> +          --replace "${x}" "${y}"
> +      done
> +    '';
> +  };

There are too much  hardcode path in dde,  library in this pr does need these functions，but some of DDE core components need this function to generate the patch：

https://github.com/linuxdeepin/dde-nixos/blob/main/packages/core/dde-file-manager/default.nix
https://github.com/linuxdeepin/dde-nixos/blob/main/packages/go-package/dde-daemon/default.nix
https://github.com/linuxdeepin/dde-nixos/blob/main/packages/core/dde-session-shell/default.nix
https://github.com/linuxdeepin/dde-nixos/blob/main/packages/core/dde-session-ui/default.nix

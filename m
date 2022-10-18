From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Tue, 18 Oct 2022 18:46:34 +0000
Message-ID: <196624.rc998593333@nixpkgs.nixlore.dev>
In-Reply-To: <196624.patch.290d7b281960@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev> <196624.patch.290d7b281960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#discussion_r998593333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    cmakeFlags = lib.optionals (msaClientID != "") ["-DLauncher_MSA_CLIENT_ID=${msaClientID}"];
> +    dontWrapQtApps = true;
> +
> +    postUnpack = ''
> +      rm -rf source/libraries/libnbtplusplus
> +      mkdir source/libraries/libnbtplusplus
> +      cp -a ${libnbtplusplus}/* source/libraries/libnbtplusplus
> +      chmod -R a+r+w source/libraries/libnbtplusplus

```suggestion
      chmod -R +rw source/libraries/libnbtplusplus
```

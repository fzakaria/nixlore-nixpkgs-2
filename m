From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlprop: init at 2022-08-18
Date: Wed, 30 Nov 2022 15:27:01 +0000
Message-ID: <202931.rc1036114956@nixpkgs.nixlore.dev>
In-Reply-To: <202931.rc1035265733@nixpkgs.nixlore.dev>
References: <202931@nixpkgs.nixlore.dev> <202931.rc1035265733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202931#discussion_r1036114956
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wlprop/default.nix b/pkgs/tools/wayland/wlprop/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildInputs = [ gawk jq slurp sway ];
> +
> +  dontBuild = true;
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    install -Dm755 wlprop.sh $out/bin/wlprop

Does not build for me, but was able to drop mkdir without adding "d" without any issues:
```
install: cannot create directory 'wlprop.sh': File exists
```

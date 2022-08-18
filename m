From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd-mana: init at 2.6.5
Date: Thu, 18 Aug 2022 16:30:35 +0000
Message-ID: <186986.rc949363552@nixpkgs.nixlore.dev>
In-Reply-To: <186986.patch.f3cea6317f9b@nixpkgs.nixlore.dev>
References: <186986@nixpkgs.nixlore.dev> <186986.patch.f3cea6317f9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186986#discussion_r949363552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hostapd-mana/default.nix b/pkgs/tools/networking/hostapd-mana/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    cd hostapd
> +    cp -v defconfig .config
> +    echo "$extraConfig" >> .config
> +    substituteInPlace Makefile --replace /usr/local $out
> +    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE $(pkg-config --cflags libnl-3.0)"
> +  '';
> +
> +  preInstall = "mkdir -p $out/bin";

```suggestion
  preInstall = ''
    mkdir -p $out/bin
  '';
```

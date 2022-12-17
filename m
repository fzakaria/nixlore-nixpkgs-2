From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clash-geoip: 20220912 -> 20221212
Date: Sat, 17 Dec 2022 08:39:55 +0000
Message-ID: <205275.rc1051367890@nixpkgs.nixlore.dev>
In-Reply-To: <205275.patch.62fa8fe959b5@nixpkgs.nixlore.dev>
References: <205275@nixpkgs.nixlore.dev> <205275.patch.62fa8fe959b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205275#discussion_r1051367890
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/clash-geoip/default.nix b/pkgs/data/misc/clash-geoip/default.nix
> @@ -1,23 +1,25 @@
> [...]
>      runHook preInstall
>      mkdir -p $out/etc/clash
> -    install -Dm 0644 $data -D $out/etc/clash/Country.mmdb
> +    install -Dm 0644 $src -D $out/etc/clash/Country.mmdb
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = ./update.sh;

That one might just work as well (less code)

```suggestion
  passthru = {
    updateScript = nix-update-script {
      attrPath = pname;
    };
  };
```

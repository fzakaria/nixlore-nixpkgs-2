From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] grafana: 7.5.10 -> 7.5.11, fix CVE-2021-39226
Date: Wed, 06 Oct 2021 17:40:47 +0000
Message-ID: <140748.rc723536185@nixpkgs.nixlore.dev>
In-Reply-To: <140748.patch.75415b03c09c@nixpkgs.nixlore.dev>
References: <140748@nixpkgs.nixlore.dev> <140748.patch.75415b03c09c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140748#discussion_r723536185
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
> @@ -2,23 +2,23 @@
> [...]
> -    sha256 = "sha256-e+Nkw9TLQoJfJUSXEGvqqWJMcwjNoN0JoB/zfIPHxYw=";
> +    sha256 = "sha256-iwZeTzcXHbc3w7V53h14JAlGEJEW0mJqVtJ/2mj2DLo=";
>    };
>  
>    srcStatic = fetchurl {
>      url = "https://dl.grafana.com/oss/release/grafana-${version}.linux-amd64.tar.gz";
> -    sha256 = "sha256-xwbd5Qu+btRSqowXCVhmceOGiXiSHeBamJi0Tx79zsc=";
> +    sha256 = "sha256-MkTQztSNLelybJo71tXwjBtqCB1CZlQB4DP8SjHFfV0=";

Hum I do not get the same hash on my end :confused: 

```
$ nix-build -A grafana
these derivations will be built:
  /nix/store/dzaqkmng6l4d56ssidyj2ww2pnph2mi1-grafana-7.5.11.linux-amd64.tar.gz.drv
  /nix/store/68y66wb5c1iy4r306rfrp0v7kv66idcy-grafana-7.5.11.drv
building '/nix/store/dzaqkmng6l4d56ssidyj2ww2pnph2mi1-grafana-7.5.11.linux-amd64.tar.gz.drv'...

trying https://dl.grafana.com/oss/release/grafana-7.5.11.linux-amd64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 49.7M  100 49.7M    0     0  29.8M      0  0:00:01  0:00:01 --:--:-- 29.8M
hash mismatch in fixed-output derivation '/nix/store/ycsi4974d8wx0wybvgz3gpy89nzfbsi8-grafana-7.5.11.linux-amd64.tar.gz':
  wanted: sha256:0pbxqlqlmz1kw00m8rj23l46l6wcy3axcfwsdirfjbcdsk7d0i1j
  got:    sha256:1hp03rdz5cj0y00ksmipf6vsnjwghlnjzlpp9p47d3mcidld3ign
 ```
 
 It might be similar to the situation encountered in #130201

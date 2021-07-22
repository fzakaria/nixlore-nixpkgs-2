From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tidyp: revert to fetchurl
Date: Thu, 22 Jul 2021 00:29:25 +0000
Message-ID: <130999.rc674429119@nixpkgs.nixlore.dev>
In-Reply-To: <130999.rc674428062@nixpkgs.nixlore.dev>
References: <130999@nixpkgs.nixlore.dev> <130999.rc674428062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130999#discussion_r674429119
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tidyp/default.nix b/pkgs/development/libraries/tidyp/default.nix
> @@ -1,14 +1,12 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "petdance";
> -    repo = "tidyp";
> -    rev = version;
> -    sha256 = "0jslskziwzk4hb6i640fvpnbv2zxrvim6pdx2gwx5wyc64aviskc";
> +  src = fetchurl {
> +    url = "https://github.com/downloads/petdance/tidyp/${pname}-${version}.tar.gz";

Hmm... it seems to work for me? 

```
grahamc@hyperchicken:~/projects/github.com/NixOS/nixpkgs/ > nix-build /nix/store/jg3qgrbmnm1vanljm2w2q30q48h84kg6-tidyp-1.04.tar.gz.drv --check
checking outputs of '/nix/store/jg3qgrbmnm1vanljm2w2q30q48h84kg6-tidyp-1.04.tar.gz.drv'...

trying http://tarballs.nixos.org/sha256/0f5ky0ih4vap9c6j312jn73vn8m2bj69pl2yd3a5nmv35k9zmc10
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  647k  100  647k    0     0   929k      0 --:--:-- --:--:-- --:--:--  929k
/nix/store/gbwl81l8rkypk47bi7y3bh70sk66rp0x-tidyp-1.04.tar.gz
```

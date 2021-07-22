From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tidyp: revert to fetchurl
Date: Thu, 22 Jul 2021 00:30:45 +0000
Message-ID: <130999.rc674429500@nixpkgs.nixlore.dev>
In-Reply-To: <130999.rc674428062@nixpkgs.nixlore.dev>
References: <130999@nixpkgs.nixlore.dev> <130999.rc674428062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130999#discussion_r674429500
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

No, still seems fine:

```
grahamc@hyperchicken:~/projects/github.com/NixOS/nixpkgs/ > curl -L https://github.com/downloads/petdance/tidyp/tidyp-1.04.tar.gz --output foo
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   426  100   426    0     0    460      0 --:--:-- --:--:-- --:--:--   460
100  647k  100  647k    0     0   464k      0  0:00:01  0:00:01 --:--:-- 2900k
grahamc@hyperchicken:~/projects/github.com/NixOS/nixpkgs/ > sha256sum foo
20b0fad32c63575bd4685ed09b8c5ca222bbc7b15284210d4b576d0223f0b338  foo


grahamc@hyperchicken:~/projects/github.com/NixOS/nixpkgs/ > sha256sum /nix/store/gbwl81l8rkypk47bi7y3bh70sk66rp0x-tidyp-1.04.tar.gz
20b0fad32c63575bd4685ed09b8c5ca222bbc7b15284210d4b576d0223f0b338  /nix/store/gbwl81l8rkypk47bi7y3bh70sk66rp0x-tidyp-1.04.tar.gz

```

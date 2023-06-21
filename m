From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wavebox: 4.11.3->10.114.26-2
Date: Wed, 21 Jun 2023 14:09:47 +0000
Message-ID: <200938.rc1237069319@nixpkgs.nixlore.dev>
In-Reply-To: <200938.patch.115710e54d2a@nixpkgs.nixlore.dev>
References: <200938@nixpkgs.nixlore.dev> <200938.patch.115710e54d2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200938#discussion_r1237069319
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
> @@ -1,67 +1,89 @@
> [...]
> +stdenv.mkDerivation {
>    pname = "wavebox";
>    inherit version;
>    src = fetchurl {
> -    url = "https://github.com/wavebox/waveboxapp/releases/download/v${version}/${tarball}";
> -    sha256 = "0z04071lq9bfyrlg034fmvd4346swgfhxbmsnl12m7c2m2b9z784";
> +    url = "https://download.wavebox.app/stable/linux/tar/${tarball}";
> +    sha256 = "084z1fgvsb797abxh94d442q5n3xrmwmfxf9sk7lm6scda43nl9a";

It seems that the hash changed:

```
vin@scadrial ~/w/v/n/master ((e032c6f3)) [1] 4.8s> nix build .#wavebox -L
Wavebox_10.111.36> trying https://download.wavebox.app/stable/linux/tar/Wavebox_10.111.36-2.tar.gz
Wavebox_10.111.36>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
Wavebox_10.111.36>                                  Dload  Upload   Total   Spent    Left  Speed
Wavebox_10.111.36> 100  179M  100  179M    0     0  4574k      0  0:00:40  0:00:40 --:--:-- 5246k
error: hash mismatch in fixed-output derivation '/nix/store/0c5md1i7l0wwlakwqpaj276m1irwhvs3-Wavebox_10.111.36-2.tar.gz.drv':
         specified: sha256-KlE7iGpMm0rP1Ml1V3nNfdiCBSGNJNiXOuksvZ8LnyA=
            got:    sha256-K5OWIQpAM4FNML/Rfd1Yp/TGI0CgQIBZs5XDfkXKh3c=
error: 1 dependencies of derivation '/nix/store/3p4fznrsc42v33kpx1sx173k16x6q7q1-wavebox-10.111.36-2.drv' failed to build
```

```suggestion
    sha256 = "sha256-K5OWIQpAM4FNML/Rfd1Yp/TGI0CgQIBZs5XDfkXKh3c=";
```

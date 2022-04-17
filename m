From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hw-probe: init at 1.6.4
Date: Sun, 17 Apr 2022 16:17:01 +0000
Message-ID: <168787.c1100909180@nixpkgs.nixlore.dev>
In-Reply-To: <168787@nixpkgs.nixlore.dev>
References: <168787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168787#issuecomment-1100909180
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@linuxhw Since you're around, I thought I'd just check.

I appear to be missing these logs:

https://user-images.githubusercontent.com/337811/163722162-22b3415a-aea4-4740-b984-fc1d09134eff.png

I'm guessing these are all just due to boot flags and things of that nature rather than anything packaging related?

* `Biosdecode`: Here's the binary from dmidecode
```shell
$ nix-shell -p dmidecode --run 'ls -l $(which biosdecode) ; printf "VERSION: " ; biosdecode --version'
-r-xr-xr-x 1 root root 27680 Dec 31  1969 /nix/store/vqd0a65pxla9qnas0bq7i8rfgmadizxz-dmidecode-3.2/bin/biosdecode
VERSION: 3.2
```
* `I2cdetect`: Binary from i2c-tools. I'm guessing this is not a problem and I simply don't have any i2c busses on my laptop.
```shell
$ nix-shell -p i2c-tools --run 'ls -l $(which i2cdetect) ; printf "LIST: " ; i2cdetect -l'
-r-xr-xr-x 1 root root 30792 Dec 31  1969 /nix/store/98js1cgw8g4pa2xigqg6nn3fvwicgwwn-i2c-tools-4.3/bin/i2cdetect
LIST: 
```
* `mcelog`: Binary from mcelog
```shell
$ nix-shell -p mcelog --run 'ls -l $(which mcelog) ; printf "VERSION: " ; mcelog --version'
-r-xr-xr-x 1 root root 166384 Dec 31  1969 /nix/store/4xgy1v8pl0sb8vnrnrv1v58kbkjs19kk-mcelog-178/bin/mcelog
VERSION: mcelog 178
```
* `Xorg.log`: I'm not sure about this one. I think these logs are available via `journalctl -b -u display-manager.service`

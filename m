From: "simoneruffini" <simoneruffini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-one-mono: init at 1.2.0
Date: Fri, 19 May 2023 23:30:31 +0000
Message-ID: <232467.c1555370950@nixpkgs.nixlore.dev>
In-Reply-To: <232467@nixpkgs.nixlore.dev>
References: <232467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232467#issuecomment-1555370950
X-GitHub-Login: simoneruffini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do see all opentype fonts when I run fc-cache -f -v && fc-list | grep opentype | grep intel.

Mhh, thats strange, will double check.

>Well, there are 2 archives now, so it has to unpack them both. It only unpacks each archive once, though.

Ok but my output is that it unpacks both archives 2 times hence 4 unpackings.
Output of `nix-build`
```sh
building '/nix/store/sgs0sc7rrdi59k57pl2j8063qcs7b85z-otf.zip.drv'...
building '/nix/store/3q58q05k79r6zc889jb2w3i3j84flp91-ttf.zip.drv'...

trying https://github.com/intel/intel-one-mono/releases/download/V1.2.0/ttf.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
100  277k  100  277k    0     0   142k      0  0:00:01  0:00:01 --:--:-- 8897k

trying https://github.com/intel/intel-one-mono/releases/download/V1.2.0/otf.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  345k  100  345k    0     0   388k      0 --:--:-- --:--:-- --:--:--  388k
checking outputs of '/nix/store/8x6y8pxanbggi96ryf022xkjd7ix9ykc-intel-one-mono-1.2.0.drv'...
unpacking sources
unpacking source archive /nix/store/jlmylwkav8mlsnhq4r7j42rrd4w5yq3x-otf.zip
Archive:  /nix/store/jlmylwkav8mlsnhq4r7j42rrd4w5yq3x-otf.zip
   creating: src/otf/
  inflating: src/__MACOSX/._otf
  inflating: src/otf/intelone-mono-font-family-medium.otf
  inflating: src/__MACOSX/otf/._intelone-mono-font-family-medium.otf
  inflating: src/otf/.DS_Store
  inflating: src/__MACOSX/otf/._.DS_Store
  inflating: src/otf/intelone-mono-font-family-regular.otf
  inflating: src/__MACOSX/otf/._intelone-mono-font-family-regular.otf
  inflating: src/otf/intelone-mono-font-family-light.otf
  inflating: src/__MACOSX/otf/._intelone-mono-font-family-light.otf
  inflating: src/otf/intelone-mono-font-family-mediumitalic.otf
  inflating: src/__MACOSX/otf/._intelone-mono-font-family-mediumitalic.otf
  inflating: src/otf/intelone-mono-font-family-lightitalic.otf
  inflating: src/__MACOSX/otf/._intelone-mono-font-family-lightitalic.otf
  inflating: src/otf/intelone-mono-font-family-italic.otf
  inflating: src/__MACOSX/otf/._intelone-mono-font-family-italic.otf
  inflating: src/otf/intelone-mono-font-family-bolditalic.otf
  inflating: src/__MACOSX/otf/._intelone-mono-font-family-bolditalic.otf
  inflating: src/otf/intelone-mono-font-family-bold.otf
  inflating: src/__MACOSX/otf/._intelone-mono-font-family-bold.otf
Archive:  /nix/store/b7hk1qhx0qr7vabmk9jri1s1pz72k1wi-ttf.zip
   creating: src/ttf/
  inflating: src/__MACOSX/._ttf
  inflating: src/ttf/intelone-mono-font-family-mediumitalic.ttf
  inflating: src/__MACOSX/ttf/._intelone-mono-font-family-mediumitalic.ttf
  inflating: src/ttf/intelone-mono-font-family-light.ttf
  inflating: src/__MACOSX/ttf/._intelone-mono-font-family-light.ttf
  inflating: src/ttf/intelone-mono-font-family-regular.ttf
  inflating: src/__MACOSX/ttf/._intelone-mono-font-family-regular.ttf
  inflating: src/ttf/.DS_Store
  inflating: src/__MACOSX/ttf/._.DS_Store
  inflating: src/ttf/intelone-mono-font-family-medium.ttf
  inflating: src/__MACOSX/ttf/._intelone-mono-font-family-medium.ttf
  inflating: src/ttf/intelone-mono-font-family-bold.ttf
  inflating: src/__MACOSX/ttf/._intelone-mono-font-family-bold.ttf
  inflating: src/ttf/intelone-mono-font-family-italic.ttf
  inflating: src/__MACOSX/ttf/._intelone-mono-font-family-italic.ttf
  inflating: src/ttf/intelone-mono-font-family-lightitalic.ttf
  inflating: src/__MACOSX/ttf/._intelone-mono-font-family-lightitalic.ttf
  inflating: src/ttf/intelone-mono-font-family-bolditalic.ttf
  inflating: src/__MACOSX/ttf/._intelone-mono-font-family-bolditalic.ttf
unpacking source archive /nix/store/b7hk1qhx0qr7vabmk9jri1s1pz72k1wi-ttf.zip
Archive:  /nix/store/jlmylwkav8mlsnhq4r7j42rrd4w5yq3x-otf.zip
  inflating: src/__MACOSX/._otf
  inflating: src/otf/intelone-mono-font-family-medium.otf
  inflating: src/__MACOSX/otf/._intelone-mono-font-family-medium.otf
  inflating: src/otf/.DS_Store
  inflating: src/__MACOSX/otf/._.DS_Store
  inflating: src/otf/intelone-mono-font-family-regular.otf
  inflating: src/__MACOSX/otf/._intelone-mono-font-family-regular.otf
  inflating: src/otf/intelone-mono-font-family-light.otf
  inflating: src/__MACOSX/otf/._intelone-mono-font-family-light.otf
  inflating: src/otf/intelone-mono-font-family-mediumitalic.otf
  inflating: src/__MACOSX/otf/._intelone-mono-font-family-mediumitalic.otf
  inflating: src/otf/intelone-mono-font-family-lightitalic.otf
  inflating: src/__MACOSX/otf/._intelone-mono-font-family-lightitalic.otf
  inflating: src/otf/intelone-mono-font-family-italic.otf
  inflating: src/__MACOSX/otf/._intelone-mono-font-family-italic.otf
  inflating: src/otf/intelone-mono-font-family-bolditalic.otf
  inflating: src/__MACOSX/otf/._intelone-mono-font-family-bolditalic.otf
  inflating: src/otf/intelone-mono-font-family-bold.otf
  inflating: src/__MACOSX/otf/._intelone-mono-font-family-bold.otf
Archive:  /nix/store/b7hk1qhx0qr7vabmk9jri1s1pz72k1wi-ttf.zip
  inflating: src/__MACOSX/._ttf
  inflating: src/ttf/intelone-mono-font-family-mediumitalic.ttf
  inflating: src/__MACOSX/ttf/._intelone-mono-font-family-mediumitalic.ttf
  inflating: src/ttf/intelone-mono-font-family-light.ttf
  inflating: src/__MACOSX/ttf/._intelone-mono-font-family-light.ttf
  inflating: src/ttf/intelone-mono-font-family-regular.ttf
  inflating: src/__MACOSX/ttf/._intelone-mono-font-family-regular.ttf
  inflating: src/ttf/.DS_Store
  inflating: src/__MACOSX/ttf/._.DS_Store
  inflating: src/ttf/intelone-mono-font-family-medium.ttf
  inflating: src/__MACOSX/ttf/._intelone-mono-font-family-medium.ttf
  inflating: src/ttf/intelone-mono-font-family-bold.ttf
  inflating: src/__MACOSX/ttf/._intelone-mono-font-family-bold.ttf
  inflating: src/ttf/intelone-mono-font-family-italic.ttf
  inflating: src/__MACOSX/ttf/._intelone-mono-font-family-italic.ttf
  inflating: src/ttf/intelone-mono-font-family-lightitalic.ttf
  inflating: src/__MACOSX/ttf/._intelone-mono-font-family-lightitalic.ttf
  inflating: src/ttf/intelone-mono-font-family-bolditalic.ttf
  inflating: src/__MACOSX/ttf/._intelone-mono-font-family-bolditalic.ttf
source root is src
setting SOURCE_DATE_EPOCH to timestamp 1682973133 of file src/otf/.DS_Store
installing
/nix/store/qhi99dczgrc1w0x5vq9q8avirlhshm0a-intel-one-mono-1.2.0
```
As you can se is extracted twice
